// lib/services/ux_enhancement_service.dart

import 'dart:async';
import 'package:flutter/material.dart';

/// Enhanced UX service for Week 7 Day 4-5 optimizations
/// Provides user-friendly error handling, feedback, and guidance
class UXEnhancementService {
  // --- ERROR HANDLING ENHANCEMENT ---

  /// Enhanced error types with recovery suggestions
  static const Map<String, Map<String, String>> errorMessages = {
    'connection_failed': {
      'title': 'Connection Failed',
      'message':
          'Unable to connect to the server. Please check your internet connection.',
      'action': 'Try Again',
      'suggestion':
          'Make sure you have a stable internet connection and the server is running.',
    },
    'timeout': {
      'title': 'Request Timeout',
      'message': 'The request took too long to complete.',
      'action': 'Retry',
      'suggestion':
          'Check your internet speed. Try switching between WiFi and mobile data.',
    },
    'server_error': {
      'title': 'Server Error',
      'message': 'Something went wrong on our end.',
      'action': 'Retry',
      'suggestion': 'This is temporary. Please try again in a few moments.',
    },
    'validation_error': {
      'title': 'Validation Error',
      'message': 'Please check your input and try again.',
      'action': 'Review',
      'suggestion': 'Make sure all required fields are filled correctly.',
    },
    'authentication_error': {
      'title': 'Authentication Failed',
      'message': 'Your session has expired.',
      'action': 'Login',
      'suggestion': 'Please log in again to continue.',
    },
    'permission_denied': {
      'title': 'Permission Denied',
      'message': 'You don\'t have permission to perform this action.',
      'action': 'Contact Admin',
      'suggestion': 'Contact your administrator for access permissions.',
    },
  };

  /// Get enhanced error information based on error type
  static Map<String, String> getErrorInfo(String errorType) {
    return errorMessages[errorType] ??
        {
          'title': 'Unknown Error',
          'message': 'An unexpected error occurred.',
          'action': 'Try Again',
          'suggestion': 'If this problem persists, please contact support.',
        };
  }

  /// Parse API exception and return appropriate error type
  static String parseErrorType(dynamic error) {
    final errorString = error.toString().toLowerCase();

    if (errorString.contains('socketexception') ||
        errorString.contains('cannot connect')) {
      return 'connection_failed';
    } else if (errorString.contains('timeout')) {
      return 'timeout';
    } else if (errorString.contains('validation') ||
        errorString.contains('required')) {
      return 'validation_error';
    } else if (errorString.contains('unauthorized') ||
        errorString.contains('authentication')) {
      return 'authentication_error';
    } else if (errorString.contains('forbidden') ||
        errorString.contains('permission')) {
      return 'permission_denied';
    } else if (errorString.contains('server') || errorString.contains('500')) {
      return 'server_error';
    }

    return 'unknown_error';
  }

  // --- LOADING STATE ENHANCEMENT ---

  /// Enhanced loading states with descriptive messages
  static const Map<String, String> loadingMessages = {
    'submitting_report': 'Submitting your disaster report...',
    'uploading_images': 'Uploading images...',
    'authenticating': 'Signing you in...',
    'fetching_reports': 'Loading reports...',
    'fetching_statistics': 'Loading dashboard statistics...',
    'updating_profile': 'Updating your profile...',
    'loading_history': 'Loading your submission history...',
    'syncing_data': 'Syncing with server...',
    'processing': 'Processing your request...',
  };

  /// Get descriptive loading message
  static String getLoadingMessage(String operation) {
    return loadingMessages[operation] ?? 'Please wait...';
  }

  // --- USER GUIDANCE SYSTEM ---

  /// Helpful tooltips for different UI elements
  static const Map<String, String> tooltips = {
    'disaster_type':
        'Select the type of disaster you\'re reporting. Choose the most appropriate category.',
    'severity_level':
        'Rate the severity from 1 (minor) to 5 (critical) based on immediate danger and impact.',
    'location_picker':
        'Tap to select the disaster location. Use the map or enter coordinates manually.',
    'team_info':
        'Provide your rescue team details including team name and contact information.',
    'victim_count':
        'Enter the number of people affected or requiring assistance.',
    'upload_images':
        'Add photos to help emergency responders understand the situation better.',
    'additional_notes':
        'Include any other important details that might help emergency response.',
    'submit_report':
        'Review all information before submitting. Reports cannot be edited after submission.',
  };

  /// Get tooltip text for UI element
  static String getTooltip(String elementKey) {
    return tooltips[elementKey] ?? 'Tap for more information';
  }

  // --- FORM VALIDATION HELPERS ---

  /// Real-time validation messages
  static Map<String, String> validateForm(Map<String, dynamic> formData) {
    Map<String, String> errors = {};

    // Team name validation
    if (formData['teamName']?.isEmpty ?? true) {
      errors['teamName'] = 'Team name is required';
    } else if ((formData['teamName'] as String).length < 3) {
      errors['teamName'] = 'Team name must be at least 3 characters';
    }

    // Phone validation
    final phone = formData['phone'] as String?;
    if (phone?.isEmpty ?? true) {
      errors['phone'] = 'Contact phone is required';
    } else if (!RegExp(r'^\+?[\d\s\-\(\)]+$').hasMatch(phone!)) {
      errors['phone'] = 'Please enter a valid phone number';
    }

    // Personnel count validation
    final personnelCount = formData['personnelCount'] as int?;
    if (personnelCount == null || personnelCount < 1) {
      errors['personnelCount'] = 'Personnel count must be at least 1';
    } else if (personnelCount > 100) {
      errors['personnelCount'] =
          'Personnel count seems too high. Please verify.';
    }

    // Location validation
    if (formData['gpsLocation'] == null) {
      errors['location'] = 'Location is required for emergency response';
    }

    // Disaster type validation
    if (formData['disasterType']?.isEmpty ?? true) {
      errors['disasterType'] = 'Please select the type of disaster';
    }

    return errors;
  }

  // --- SUCCESS FEEDBACK ---

  /// Success messages for different operations
  static const Map<String, Map<String, String>> successMessages = {
    'report_submitted': {
      'title': 'Report Submitted Successfully!',
      'message': 'Your disaster report has been sent to emergency responders.',
      'icon': '✅',
    },
    'profile_updated': {
      'title': 'Profile Updated',
      'message': 'Your profile information has been saved.',
      'icon': '👤',
    },
    'login_success': {
      'title': 'Welcome Back!',
      'message': 'You have successfully logged in.',
      'icon': '🎉',
    },
    'sync_complete': {
      'title': 'Sync Complete',
      'message': 'All data has been synchronized with the server.',
      'icon': '🔄',
    },
  };

  /// Get success message information
  static Map<String, String> getSuccessInfo(String successType) {
    return successMessages[successType] ??
        {
          'title': 'Success!',
          'message': 'Operation completed successfully.',
          'icon': '✅',
        };
  }

  // --- PERFORMANCE HELPERS ---

  /// Debounce helper for form inputs to reduce API calls
  static Timer? _debounceTimer;

  static void debounce(VoidCallback callback,
      {Duration delay = const Duration(milliseconds: 500)}) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(delay, callback);
  }

  /// Connection status monitoring
  static bool _isOnline = true;
  static final StreamController<bool> _connectionController =
      StreamController<bool>.broadcast();

  static Stream<bool> get connectionStream => _connectionController.stream;
  static bool get isOnline => _isOnline;

  static void updateConnectionStatus(bool isConnected) {
    if (_isOnline != isConnected) {
      _isOnline = isConnected;
      _connectionController.add(isConnected);
    }
  }

  // --- CLEANUP ---

  static void dispose() {
    _debounceTimer?.cancel();
    _connectionController.close();
  }
}

/// Enhanced API exception with user-friendly error information
class EnhancedApiException implements Exception {
  final String errorType;
  final String message;
  final Map<String, String> errorInfo;
  final dynamic originalError;

  EnhancedApiException({
    required this.errorType,
    required this.message,
    required this.errorInfo,
    this.originalError,
  });

  factory EnhancedApiException.fromError(dynamic error) {
    final errorType = UXEnhancementService.parseErrorType(error);
    final errorInfo = UXEnhancementService.getErrorInfo(errorType);

    return EnhancedApiException(
      errorType: errorType,
      message: errorInfo['message']!,
      errorInfo: errorInfo,
      originalError: error,
    );
  }

  @override
  String toString() => message;
}
