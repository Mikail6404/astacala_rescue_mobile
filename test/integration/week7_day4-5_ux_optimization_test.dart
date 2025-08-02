// test/integration/week7_day4-5_ux_optimization_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:astacala_rescue_mobile/services/ux_enhancement_service.dart';

/// Week 7 Day 4-5 UX Optimization Test Suite
/// Validates enhanced user experience improvements for cross-platform integration
class Week7Day45UXOptimizationTest {
  /// Test enhanced error handling and user feedback
  static void testEnhancedErrorHandling() {
    print('=== Week 7 Day 4-5: Enhanced Error Handling Test ===');

    // Test 1: Error Type Parsing
    print('Test 1: Error Type Parsing');
    final connectionError = UXEnhancementService.parseErrorType(
        'SocketException: Connection failed');
    assert(connectionError == 'connection_failed',
        'Connection error parsing failed');
    print('✅ Connection error parsed correctly');

    final timeoutError =
        UXEnhancementService.parseErrorType('TimeoutException occurred');
    assert(timeoutError == 'timeout', 'Timeout error parsing failed');
    print('✅ Timeout error parsed correctly');

    final validationError = UXEnhancementService.parseErrorType(
        'Validation failed: required field missing');
    assert(validationError == 'validation_error',
        'Validation error parsing failed');
    print('✅ Validation error parsed correctly');

    // Test 2: Error Information Retrieval
    print('\nTest 2: Error Information Retrieval');
    final errorInfo = UXEnhancementService.getErrorInfo('connection_failed');
    assert(errorInfo['title'] == 'Connection Failed', 'Error title incorrect');
    assert(errorInfo['action'] == 'Try Again', 'Error action incorrect');
    assert(errorInfo['suggestion']!.contains('internet connection'),
        'Error suggestion incorrect');
    print('✅ Error information retrieved correctly');

    print('✅ Enhanced Error Handling Test: PASSED\n');
  }

  /// Test enhanced loading states and user feedback
  static void testEnhancedLoadingStates() {
    print('=== Week 7 Day 4-5: Enhanced Loading States Test ===');

    // Test 1: Loading Messages
    print('Test 1: Loading Messages');
    final submitMessage =
        UXEnhancementService.getLoadingMessage('submitting_report');
    assert(submitMessage == 'Submitting your disaster report...',
        'Submit message incorrect');
    print('✅ Submit report loading message correct');

    final uploadMessage =
        UXEnhancementService.getLoadingMessage('uploading_images');
    assert(uploadMessage == 'Uploading images...', 'Upload message incorrect');
    print('✅ Upload images loading message correct');

    final authMessage =
        UXEnhancementService.getLoadingMessage('authenticating');
    assert(authMessage == 'Signing you in...', 'Auth message incorrect');
    print('✅ Authentication loading message correct');

    // Test 2: Default Loading Message
    print('\nTest 2: Default Loading Message');
    final defaultMessage =
        UXEnhancementService.getLoadingMessage('unknown_operation');
    assert(defaultMessage == 'Please wait...', 'Default message incorrect');
    print('✅ Default loading message correct');

    print('✅ Enhanced Loading States Test: PASSED\n');
  }

  /// Test user guidance and tooltips
  static void testUserGuidanceSystem() {
    print('=== Week 7 Day 4-5: User Guidance System Test ===');

    // Test 1: Tooltip Messages
    print('Test 1: Tooltip Messages');
    final disasterTooltip = UXEnhancementService.getTooltip('disaster_type');
    assert(disasterTooltip.contains('Select the type of disaster'),
        'Disaster type tooltip incorrect');
    print('✅ Disaster type tooltip correct');

    final severityTooltip = UXEnhancementService.getTooltip('severity_level');
    assert(severityTooltip.contains('Rate the severity'),
        'Severity tooltip incorrect');
    print('✅ Severity level tooltip correct');

    final locationTooltip = UXEnhancementService.getTooltip('location_picker');
    assert(locationTooltip.contains('Tap to select'),
        'Location tooltip incorrect');
    print('✅ Location picker tooltip correct');

    // Test 2: Default Tooltip
    print('\nTest 2: Default Tooltip');
    final defaultTooltip = UXEnhancementService.getTooltip('unknown_element');
    assert(defaultTooltip == 'Tap for more information',
        'Default tooltip incorrect');
    print('✅ Default tooltip correct');

    print('✅ User Guidance System Test: PASSED\n');
  }

  /// Test form validation enhancements
  static void testFormValidationEnhancements() {
    print('=== Week 7 Day 4-5: Form Validation Enhancements Test ===');

    // Test 1: Valid Form Data
    print('Test 1: Valid Form Data');
    final validFormData = {
      'teamName': 'Rescue Team Alpha',
      'phone': '+62812345678',
      'personnelCount': 5,
      'gpsLocation': {'latitude': -6.2, 'longitude': 106.8},
      'disasterType': 'flood',
    };

    final validErrors = UXEnhancementService.validateForm(validFormData);
    assert(validErrors.isEmpty, 'Valid form should not have errors');
    print('✅ Valid form data validation passed');

    // Test 2: Invalid Form Data
    print('\nTest 2: Invalid Form Data');
    final invalidFormData = {
      'teamName': 'AB', // Too short
      'phone': 'invalid-phone',
      'personnelCount': 0, // Too low
      'gpsLocation': null, // Missing
      'disasterType': '', // Empty
    };

    final invalidErrors = UXEnhancementService.validateForm(invalidFormData);
    assert(invalidErrors.isNotEmpty, 'Invalid form should have errors');
    assert(invalidErrors.containsKey('teamName'), 'Team name error missing');
    assert(invalidErrors.containsKey('phone'), 'Phone error missing');
    assert(invalidErrors.containsKey('personnelCount'),
        'Personnel count error missing');
    assert(invalidErrors.containsKey('location'), 'Location error missing');
    assert(invalidErrors.containsKey('disasterType'),
        'Disaster type error missing');
    print('✅ Invalid form data validation passed');

    // Test 3: Edge Cases
    print('\nTest 3: Edge Cases');
    final edgeCaseData = {
      'teamName':
          'Very Long Team Name That Might Exceed Some Reasonable Limits',
      'phone': '+621234567890123456789', // Very long phone
      'personnelCount': 150, // Very high count
      'gpsLocation': {'latitude': -6.2, 'longitude': 106.8},
      'disasterType': 'flood',
    };

    final edgeErrors = UXEnhancementService.validateForm(edgeCaseData);
    assert(edgeErrors.containsKey('personnelCount'),
        'High personnel count should trigger warning');
    print('✅ Edge case validation passed');

    print('✅ Form Validation Enhancements Test: PASSED\n');
  }

  /// Test success feedback system
  static void testSuccessFeedbackSystem() {
    print('=== Week 7 Day 4-5: Success Feedback System Test ===');

    // Test 1: Success Messages
    print('Test 1: Success Messages');
    final reportSuccess =
        UXEnhancementService.getSuccessInfo('report_submitted');
    assert(reportSuccess['title'] == 'Report Submitted Successfully!',
        'Report success title incorrect');
    assert(reportSuccess['icon'] == '✅', 'Report success icon incorrect');
    print('✅ Report submission success message correct');

    final profileSuccess =
        UXEnhancementService.getSuccessInfo('profile_updated');
    assert(profileSuccess['title'] == 'Profile Updated',
        'Profile success title incorrect');
    print('✅ Profile update success message correct');

    final loginSuccess = UXEnhancementService.getSuccessInfo('login_success');
    assert(loginSuccess['title'] == 'Welcome Back!',
        'Login success title incorrect');
    print('✅ Login success message correct');

    // Test 2: Default Success Message
    print('\nTest 2: Default Success Message');
    final defaultSuccess =
        UXEnhancementService.getSuccessInfo('unknown_success');
    assert(defaultSuccess['title'] == 'Success!',
        'Default success title incorrect');
    assert(defaultSuccess['icon'] == '✅', 'Default success icon incorrect');
    print('✅ Default success message correct');

    print('✅ Success Feedback System Test: PASSED\n');
  }

  /// Test performance optimizations
  static void testPerformanceOptimizations() {
    print('=== Week 7 Day 4-5: Performance Optimizations Test ===');

    // Test 1: Connection Status Monitoring
    print('Test 1: Connection Status Monitoring');
    UXEnhancementService.updateConnectionStatus(true);
    assert(UXEnhancementService.isOnline == true,
        'Connection status should be online');
    print('✅ Online connection status updated');

    UXEnhancementService.updateConnectionStatus(false);
    assert(UXEnhancementService.isOnline == false,
        'Connection status should be offline');
    print('✅ Offline connection status updated');

    // Reset to online for other tests
    UXEnhancementService.updateConnectionStatus(true);

    // Test 2: Enhanced API Exception Creation
    print('\nTest 2: Enhanced API Exception Creation');
    final testError = Exception('Connection timeout occurred');
    final enhancedException = EnhancedApiException.fromError(testError);

    assert(enhancedException.errorType == 'timeout',
        'Error type should be timeout');
    assert(enhancedException.message.isNotEmpty,
        'Error message should not be empty');
    assert(enhancedException.errorInfo.isNotEmpty,
        'Error info should not be empty');
    print('✅ Enhanced API exception created correctly');

    print('✅ Performance Optimizations Test: PASSED\n');
  }

  /// Run comprehensive UX optimization validation
  static void runComprehensiveValidation() {
    print(
        '🚀 Starting Week 7 Day 4-5 UX Optimization Comprehensive Validation\n');

    final startTime = DateTime.now();

    try {
      // Run all test categories
      testEnhancedErrorHandling();
      testEnhancedLoadingStates();
      testUserGuidanceSystem();
      testFormValidationEnhancements();
      testSuccessFeedbackSystem();
      testPerformanceOptimizations();

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);

      print('✅ Week 7 Day 4-5 UX Optimization: ALL TESTS PASSED');
      print('📊 Test Results Summary:');
      print('   • Enhanced Error Handling: ✅ PASSED');
      print('   • Enhanced Loading States: ✅ PASSED');
      print('   • User Guidance System: ✅ PASSED');
      print('   • Form Validation Enhancements: ✅ PASSED');
      print('   • Success Feedback System: ✅ PASSED');
      print('   • Performance Optimizations: ✅ PASSED');
      print('⏱️  Total Test Duration: ${duration.inMilliseconds}ms');
      print('🎯 All UX optimization features validated successfully!');
    } catch (e, stackTrace) {
      print('❌ Week 7 Day 4-5 UX Optimization Test FAILED: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }
}

void main() {
  group('Week 7 Day 4-5 UX Optimization Tests', () {
    test('Enhanced Error Handling', () {
      Week7Day45UXOptimizationTest.testEnhancedErrorHandling();
    });

    test('Enhanced Loading States', () {
      Week7Day45UXOptimizationTest.testEnhancedLoadingStates();
    });

    test('User Guidance System', () {
      Week7Day45UXOptimizationTest.testUserGuidanceSystem();
    });

    test('Form Validation Enhancements', () {
      Week7Day45UXOptimizationTest.testFormValidationEnhancements();
    });

    test('Success Feedback System', () {
      Week7Day45UXOptimizationTest.testSuccessFeedbackSystem();
    });

    test('Performance Optimizations', () {
      Week7Day45UXOptimizationTest.testPerformanceOptimizations();
    });

    test('Comprehensive UX Optimization Validation', () {
      Week7Day45UXOptimizationTest.runComprehensiveValidation();
    });
  });
}
