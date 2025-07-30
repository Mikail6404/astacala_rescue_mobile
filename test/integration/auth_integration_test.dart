// Focused Authentication Integration Test
// Purpose: Test just the authentication flow in isolation
// Created: July 24, 2025

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import '../helpers/test_helpers.dart';
import '../../lib/services/api_service.dart';

void main() {
  // Initialize Flutter bindings for the test environment
  WidgetsFlutterBinding.ensureInitialized();

  group('Authentication Integration Test', () {
    test('should successfully authenticate and access protected endpoint',
        () async {
      // Step 1: Authenticate user
      print('=== STEP 1: Authentication ===');
      final authToken = await TestHelpers.authenticateTestUser();

      expect(authToken, isNotEmpty);
      expect(authToken.length, greaterThan(20));
      print('✅ Authentication successful, token length: ${authToken.length}');

      // Step 2: Test protected endpoint access
      print('\n=== STEP 2: Protected Endpoint Test ===');
      try {
        // Pass the token directly to avoid persistent storage issues in tests
        final response = await ApiService.getUserProfile(testToken: authToken);
        expect(response, isNotNull);
        print('✅ Protected endpoint access successful');
        print('Response keys: ${response.keys.toList()}');

        // The response should have either success=true or contain user data
        if (response.containsKey('success')) {
          expect(response['success'], isTrue);
        } else if (response.containsKey('data') ||
            response.containsKey('user')) {
          // Response contains user data directly
          print('✅ User data received in response');
        } else {
          fail(
              'Response does not contain expected success indicator or user data');
        }
      } catch (e) {
        fail('Protected endpoint access failed: $e');
      }

      print('\n🎉 Authentication integration test completed successfully!');
    });

    test('should handle authentication with multiple email formats', () async {
      // This test verifies our fallback email system works
      print('=== Testing Multiple Email Format Authentication ===');

      final authToken = await TestHelpers.authenticateTestUser();
      expect(authToken, isNotEmpty);
      print('✅ Successfully authenticated with fallback email system');
    });
  });
}
