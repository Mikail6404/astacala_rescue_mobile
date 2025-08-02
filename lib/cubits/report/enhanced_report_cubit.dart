// lib/cubits/report/enhanced_report_cubit.dart

import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/cubits/report/report_state.dart';
import 'package:astacala_rescue_mobile/models/report_data.dart';
import 'package:astacala_rescue_mobile/services/enhanced_api_service.dart';
import 'package:astacala_rescue_mobile/services/ux_enhancement_service.dart';

/// Enhanced Report Cubit with UX optimizations for Week 7 Day 4-5
class EnhancedReportCubit extends Cubit<ReportState> {
  EnhancedReportCubit() : super(ReportInitial()) {
    // Initialize network monitoring
    EnhancedApiService.initializeNetworkMonitoring();

    // Listen to connection changes
    _connectionSubscription =
        UXEnhancementService.connectionStream.listen((isConnected) {
      if (!isConnected && state is! ReportSubmissionLoading) {
        emit(ReportConnectionLost());
      }
    });
  }

  late final StreamSubscription<bool>? _connectionSubscription;
  int _retryCount = 0;

  @override
  Future<void> close() {
    _connectionSubscription?.cancel();
    UXEnhancementService.dispose();
    return super.close();
  }

  /// Enhanced report submission with progress tracking and retry logic
  Future<void> submitReportEnhanced(
    ReportData data, {
    Function(double progress)? onProgress,
    Function(String message)? onStatusUpdate,
  }) async {
    try {
      // Validate form data first
      final validationErrors = UXEnhancementService.validateForm({
        'teamName': data.teamName,
        'phone': data.phone,
        'personnelCount': data.personnelCount,
        'gpsLocation': data.gpsLocation,
        'disasterType': data.disasterType,
      });

      if (validationErrors.isNotEmpty) {
        emit(ReportValidationFailure(validationErrors));
        return;
      }

      // Check connection
      if (!UXEnhancementService.isOnline) {
        emit(ReportConnectionLost());
        return;
      }

      emit(ReportSubmissionLoading());
      onStatusUpdate?.call('Preparing your report...');
      onProgress?.call(0.1);

      // Enhanced submission with retry and progress tracking
      final result = await EnhancedApiService.submitReportWithRetry(
        title: data.disasterInfo.isNotEmpty ? data.disasterInfo : data.teamName,
        description: _buildDescription(data),
        type: _mapDisasterType(data.disasterType ?? ''),
        severity: _mapSeverityLevel(data.severity ?? ''),
        latitude: data.gpsLocation!.latitude,
        longitude: data.gpsLocation!.longitude,
        location: data.location,
        images: data.images,
        onRetry: (attempt) {
          _retryCount = attempt;
          onStatusUpdate?.call('Retrying... (Attempt $attempt)');
          emit(ReportSubmissionRetrying(attempt));
        },
        onProgress: (progress) {
          onProgress?.call(0.1 + (progress * 0.9)); // Scale to 0.1-1.0
          if (progress < 0.5) {
            onStatusUpdate?.call('Uploading report data...');
          } else if (progress < 0.9) {
            onStatusUpdate?.call('Uploading images...');
          } else {
            onStatusUpdate?.call('Finalizing submission...');
          }
        },
      );

      onProgress?.call(1.0);
      onStatusUpdate?.call('Report submitted successfully!');

      // Store success info for analytics
      _logSuccessMetrics(data);

      emit(ReportSubmissionSuccess());
    } on EnhancedApiException catch (e) {
      emit(ReportSubmissionFailure(e.message));
    } catch (e) {
      final errorType = UXEnhancementService.parseErrorType(e);
      final errorInfo = UXEnhancementService.getErrorInfo(errorType);
      emit(ReportSubmissionFailure(e.toString()));
    }
  }

  /// Enhanced report fetching with caching and optimization
  Future<void> fetchReportsEnhanced({
    int page = 1,
    String? type,
    String? severity,
    String? status,
    bool forceRefresh = false,
  }) async {
    try {
      // Show appropriate loading state
      if (page == 1) {
        emit(ReportLoading());
      } else {
        emit(ReportLoadingMore(page));
      }

      // Use enhanced API with caching
      final response = await EnhancedApiService.getReportsWithCache(
        page: page,
        type: type,
        severity: severity,
        status: status,
        forceRefresh: forceRefresh,
      );

      emit(ReportLoaded(response));
    } on EnhancedApiException catch (e) {
      emit(ReportFailure(e.message));
    } catch (e) {
      emit(ReportFailure(e.toString()));
    }
  }

  /// Enhanced dashboard statistics with caching
  Future<void> fetchDashboardStatsEnhanced({bool forceRefresh = false}) async {
    try {
      emit(DashboardStatsLoading());

      final stats = await EnhancedApiService.getStatisticsWithCache(
        forceRefresh: forceRefresh,
      );

      emit(DashboardStatsLoaded(stats));
    } on EnhancedApiException catch (e) {
      emit(ReportFailure(e.message));
    } catch (e) {
      emit(ReportFailure(e.toString()));
    }
  }

  /// Retry failed operation
  Future<void> retryLastOperation() async {
    final currentState = state;

    if (currentState is ReportSubmissionFailure) {
      // Retry submission would need stored data - this is a simplified version
      emit(ReportSubmissionLoading());
      // Implementation would retry with last submitted data
    } else if (currentState is ReportFailure) {
      // Retry fetching reports
      await fetchReportsEnhanced(forceRefresh: true);
    } else if (currentState is DashboardStatsFailure) {
      // Retry fetching statistics
      await fetchDashboardStatsEnhanced(forceRefresh: true);
    }
  }

  /// Optimistic update for report status
  Future<void> updateReportStatusOptimistically({
    required String reportId,
    required String newStatus,
  }) async {
    try {
      // Update local state optimistically
      await EnhancedApiService.updateReportStatusOptimistically(
        reportId: reportId,
        newStatus: newStatus,
      );

      // Refresh data to get actual server state
      await fetchReportsEnhanced(forceRefresh: true);
    } catch (e) {
      // If optimistic update fails, just refresh data
      await fetchReportsEnhanced(forceRefresh: true);
    }
  }

  /// Background sync for offline changes
  Future<void> performBackgroundSync() async {
    try {
      await EnhancedApiService.performBackgroundSync();

      // Emit sync complete if successful
      emit(ReportSyncComplete());
    } catch (e) {
      // Silently fail for background operations
      print('Background sync failed: $e');
    }
  }

  /// Real-time form validation
  Map<String, String> validateFormRealTime(Map<String, dynamic> formData) {
    return UXEnhancementService.validateForm(formData);
  }

  /// Get user-friendly error message
  String getErrorMessage(String errorType) {
    final errorInfo = UXEnhancementService.getErrorInfo(errorType);
    return errorInfo['message'] ?? 'An error occurred';
  }

  /// Get error recovery suggestion
  String getErrorSuggestion(String errorType) {
    final errorInfo = UXEnhancementService.getErrorInfo(errorType);
    return errorInfo['suggestion'] ?? 'Please try again';
  }

  /// Check if operation can be retried
  bool canRetryError(String errorType) {
    return !['validation_error', 'authentication_error', 'permission_denied']
        .contains(errorType);
  }

  // --- HELPER METHODS ---

  String _buildDescription(ReportData data) {
    final buffer = StringBuffer();

    // Add basic info
    buffer.writeln('Tim: ${data.teamName}');
    buffer.writeln('Jumlah Personel: ${data.personnelCount}');
    buffer.writeln('Kontak: ${data.phone}');

    // Add disaster details
    if (data.disasterInfo.isNotEmpty) {
      buffer.writeln('Info Bencana: ${data.disasterInfo}');
    }

    if (data.victimCount > 0) {
      buffer.writeln('Jumlah Korban: ${data.victimCount}');
    }

    if (data.disasterCondition != null && data.disasterCondition!.isNotEmpty) {
      buffer.writeln('Kondisi: ${data.disasterCondition}');
    }

    if (data.description.isNotEmpty) {
      buffer.writeln('Deskripsi: ${data.description}');
    }

    if (data.additionalNotes != null && data.additionalNotes!.isNotEmpty) {
      buffer.writeln('Catatan Tambahan: ${data.additionalNotes}');
    }

    return buffer.toString();
  }

  String _mapDisasterType(String disasterType) {
    // Map Indonesian disaster types to API values
    switch (disasterType.toLowerCase()) {
      case 'banjir':
        return 'flood';
      case 'gempa bumi':
        return 'earthquake';
      case 'tanah longsor':
        return 'landslide';
      case 'kebakaran':
        return 'fire';
      case 'badai':
        return 'storm';
      case 'tsunami':
        return 'tsunami';
      case 'erupsi gunung berapi':
        return 'volcanic_eruption';
      case 'kekeringan':
        return 'drought';
      default:
        return 'other';
    }
  }

  String _mapSeverityLevel(String severity) {
    // Map severity to API values
    switch (severity.toLowerCase()) {
      case 'ringan':
        return 'low';
      case 'sedang':
        return 'medium';
      case 'berat':
        return 'high';
      case 'kritis':
        return 'critical';
      default:
        return 'medium';
    }
  }

  void _logSuccessMetrics(ReportData data) {
    // Log success metrics for analytics
    print('Report submitted successfully:');
    print('- Team: ${data.teamName}');
    print('- Type: ${data.disasterType}');
    print('- Severity: ${data.severity}');
    print('- Retry count: $_retryCount');
    print('- Images: ${data.images?.length ?? 0}');
  }
}

/// Extended report states for enhanced UX
class ReportSubmissionRetrying extends ReportState {
  final int attempt;
  ReportSubmissionRetrying(this.attempt);
}

class ReportConnectionLost extends ReportState {}

class ReportValidationFailure extends ReportState {
  final Map<String, String> errors;
  ReportValidationFailure(this.errors);
}

class ReportLoadingMore extends ReportState {
  final int page;
  ReportLoadingMore(this.page);
}

class ReportSyncComplete extends ReportState {}

class DashboardStatsLoading extends ReportState {}

class DashboardStatsFailure extends ReportState {
  final String error;
  final String errorType;
  final Map<String, String> errorInfo;

  DashboardStatsFailure(this.error, this.errorType, this.errorInfo);
}

/// Enhanced success state with additional info
class ReportSubmissionSuccessEnhanced extends ReportState {
  final Map<String, dynamic> result;
  final DateTime timestamp;
  final int retryCount;

  ReportSubmissionSuccessEnhanced(this.result, this.retryCount)
      : timestamp = DateTime.now();
}

/// Enhanced loaded state with cache info
class ReportLoadedEnhanced extends ReportState {
  final Map<String, dynamic> data;
  final bool fromCache;
  final DateTime loadTime;

  ReportLoadedEnhanced(this.data, {this.fromCache = false})
      : loadTime = DateTime.now();
}

/// Enhanced failure state with recovery options
class ReportSubmissionFailureEnhanced extends ReportState {
  final String error;
  final String errorType;
  final Map<String, String> errorInfo;
  final bool canRetry;
  final int retryCount;

  ReportSubmissionFailureEnhanced(
    this.error,
    this.errorType,
    this.errorInfo,
    this.canRetry,
    this.retryCount,
  );
}
