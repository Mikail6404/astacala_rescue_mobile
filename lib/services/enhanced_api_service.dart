// lib/services/enhanced_api_service.dart

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';
import '../services/ux_enhancement_service.dart';

/// Enhanced API service with retry mechanisms and caching for Week 7 Day 4-5 optimization
class EnhancedApiService {
  // Cache configuration
  static const Duration _cacheExpiration = Duration(minutes: 5);
  static const String _cachePrefix = 'api_cache_';
  static const String _cacheTimestampPrefix = 'cache_time_';

  // Retry configuration
  static const int _maxRetries = 3;
  static const Duration _retryDelay = Duration(seconds: 2);

  // --- ENHANCED API METHODS WITH RETRY AND CACHING ---

  /// Enhanced report submission with retry logic
  static Future<Map<String, dynamic>> submitReportWithRetry({
    required String title,
    required String description,
    required String type,
    required String severity,
    required double latitude,
    required double longitude,
    required String location,
    List<File>? images,
    Function(int attempt)? onRetry,
    Function(double progress)? onProgress,
  }) async {
    return await _executeWithRetry(
      operation: 'submitting_report',
      onRetry: onRetry,
      apiCall: () async {
        // Simulate progress for image uploads
        if (images != null && images.isNotEmpty && onProgress != null) {
          onProgress(0.1); // Start upload
        }

        final result = await ApiService.submitDisasterReport(
          title: title,
          description: description,
          type: type,
          severity: severity,
          latitude: latitude,
          longitude: longitude,
          location: location,
          images: images,
        );

        if (onProgress != null) {
          onProgress(1.0); // Complete
        }

        // Clear related cache after successful submission
        await _clearCacheByPattern('reports');
        await _clearCacheByPattern('statistics');

        return result;
      },
    );
  }

  /// Enhanced report fetching with caching
  static Future<Map<String, dynamic>> getReportsWithCache({
    int page = 1,
    String? type,
    String? severity,
    String? status,
    bool forceRefresh = false,
  }) async {
    final cacheKey =
        'reports_${page}_${type ?? 'all'}_${severity ?? 'all'}_${status ?? 'all'}';

    // Try cache first (unless force refresh)
    if (!forceRefresh) {
      final cachedData = await _getCachedData(cacheKey);
      if (cachedData != null) {
        return cachedData;
      }
    }

    // Fetch from API with retry
    final result = await _executeWithRetry(
      operation: 'fetching_reports',
      apiCall: () => ApiService.getDisasterReports(
        page: page,
        type: type,
        severity: severity,
        status: status,
      ),
    );

    // Cache the result
    await _cacheData(cacheKey, result);

    return result;
  }

  /// Enhanced statistics fetching with caching
  static Future<Map<String, dynamic>> getStatisticsWithCache({
    bool forceRefresh = false,
  }) async {
    const cacheKey = 'statistics_dashboard';

    // Try cache first (unless force refresh)
    if (!forceRefresh) {
      final cachedData = await _getCachedData(cacheKey);
      if (cachedData != null) {
        return cachedData;
      }
    }

    // Fetch from API with retry
    final result = await _executeWithRetry(
      operation: 'fetching_statistics',
      apiCall: () => ApiService.getDashboardStatistics(),
    );

    // Cache the result
    await _cacheData(cacheKey, result);

    return result;
  }

  /// Enhanced authentication with better error handling
  static Future<Map<String, dynamic>> authenticateWithRetry({
    required String email,
    required String password,
    Function(int attempt)? onRetry,
  }) async {
    return await _executeWithRetry(
      operation: 'authenticating',
      onRetry: onRetry,
      apiCall: () async {
        final result = await ApiService.login(email: email, password: password);

        // Clear all cache on successful login (fresh start)
        await _clearAllCache();

        return result;
      },
    );
  }

  // --- RETRY MECHANISM ---

  /// Execute API call with retry logic
  static Future<Map<String, dynamic>> _executeWithRetry({
    required String operation,
    required Future<Map<String, dynamic>> Function() apiCall,
    Function(int attempt)? onRetry,
  }) async {
    int attempt = 0;
    Exception? lastException;

    while (attempt < _maxRetries) {
      try {
        attempt++;
        return await apiCall();
      } catch (e) {
        lastException = EnhancedApiException.fromError(e);

        // Don't retry on certain errors
        if (_shouldNotRetry(e)) {
          throw lastException;
        }

        // If this was the last attempt, throw the exception
        if (attempt >= _maxRetries) {
          throw lastException;
        }

        // Notify about retry attempt
        onRetry?.call(attempt);

        // Wait before retry with exponential backoff
        await Future.delayed(_retryDelay * attempt);
      }
    }

    throw lastException!;
  }

  /// Check if error should not be retried
  static bool _shouldNotRetry(dynamic error) {
    final errorString = error.toString().toLowerCase();

    // Don't retry validation errors, authentication errors, or permission errors
    return errorString.contains('validation') ||
        errorString.contains('unauthorized') ||
        errorString.contains('forbidden') ||
        errorString.contains('400') ||
        errorString.contains('401') ||
        errorString.contains('403') ||
        errorString.contains('422');
  }

  // --- CACHING SYSTEM ---

  /// Cache data with timestamp
  static Future<void> _cacheData(String key, Map<String, dynamic> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now().millisecondsSinceEpoch;

      await prefs.setString(_cachePrefix + key, jsonEncode(data));
      await prefs.setInt(_cacheTimestampPrefix + key, now);
    } catch (e) {
      // Silently fail if caching is not available
      print('Failed to cache data: $e');
    }
  }

  /// Get cached data if still valid
  static Future<Map<String, dynamic>?> _getCachedData(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final dataString = prefs.getString(_cachePrefix + key);
      final timestamp = prefs.getInt(_cacheTimestampPrefix + key);

      if (dataString == null || timestamp == null) {
        return null;
      }

      final now = DateTime.now().millisecondsSinceEpoch;
      final cacheAge = now - timestamp;

      // Check if cache is still valid
      if (cacheAge > _cacheExpiration.inMilliseconds) {
        // Cache expired, remove it
        await _removeCachedData(key);
        return null;
      }

      return jsonDecode(dataString) as Map<String, dynamic>;
    } catch (e) {
      // If there's any error reading cache, return null
      return null;
    }
  }

  /// Remove specific cached data
  static Future<void> _removeCachedData(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_cachePrefix + key);
      await prefs.remove(_cacheTimestampPrefix + key);
    } catch (e) {
      // Silently fail
    }
  }

  /// Clear cache by pattern
  static Future<void> _clearCacheByPattern(String pattern) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();

      for (final key in keys) {
        if (key.startsWith(_cachePrefix) && key.contains(pattern)) {
          await prefs.remove(key);
          // Also remove timestamp
          final timestampKey =
              key.replaceFirst(_cachePrefix, _cacheTimestampPrefix);
          await prefs.remove(timestampKey);
        }
      }
    } catch (e) {
      // Silently fail
    }
  }

  /// Clear all cached data
  static Future<void> _clearAllCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final keys = prefs.getKeys();

      for (final key in keys) {
        if (key.startsWith(_cachePrefix) ||
            key.startsWith(_cacheTimestampPrefix)) {
          await prefs.remove(key);
        }
      }
    } catch (e) {
      // Silently fail
    }
  }

  // --- BACKGROUND SYNC ---

  /// Background sync for pending operations
  static Future<void> performBackgroundSync() async {
    try {
      // Check connection status
      if (!UXEnhancementService.isOnline) {
        return;
      }

      // Refresh critical data in background
      await getStatisticsWithCache(forceRefresh: true);
      await getReportsWithCache(forceRefresh: true);
    } catch (e) {
      // Silently fail for background operations
      print('Background sync failed: $e');
    }
  }

  // --- OPTIMISTIC UPDATES ---

  /// Update local cache optimistically before API call
  static Future<void> updateReportStatusOptimistically({
    required String reportId,
    required String newStatus,
  }) async {
    try {
      // This would update local cache immediately
      // In a real implementation, you'd update cached report data
      print('Optimistically updating report $reportId to status $newStatus');

      // Clear affected cache to force refresh
      await _clearCacheByPattern('reports');
    } catch (e) {
      // Silently fail
    }
  }

  // --- NETWORK MONITORING ---

  /// Initialize network monitoring
  static void initializeNetworkMonitoring() {
    // This would set up network connectivity monitoring
    // For now, we'll simulate it
    Timer.periodic(const Duration(seconds: 10), (timer) {
      _checkNetworkConnectivity();
    });
  }

  static void _checkNetworkConnectivity() async {
    try {
      // Simple connectivity check
      final result = await InternetAddress.lookup('google.com');
      final isConnected = result.isNotEmpty && result[0].rawAddress.isNotEmpty;
      UXEnhancementService.updateConnectionStatus(isConnected);
    } catch (e) {
      UXEnhancementService.updateConnectionStatus(false);
    }
  }
}
