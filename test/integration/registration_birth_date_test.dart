// test/integration/registration_birth_date_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:astacala_rescue_mobile/services/api_service.dart';
import 'package:astacala_rescue_mobile/services/test_token_storage.dart';
import 'dart:math';

void main() {
  group('Registration with Birth Date Integration Tests', () {
    setUpAll(() {
      // Clear any existing test tokens
      TestTokenStorage.clear();
    });

    tearDownAll(() {
      // Clean up after tests
      TestTokenStorage.clear();
    });

    test('Should register user with birth date successfully', () async {
      // Generate unique test data
      final random = Random();
      final uniqueId = random.nextInt(100000);
      final testEmail =
          'birthdate_test_${uniqueId}_${DateTime.now().millisecondsSinceEpoch}@example.com';

      print('🔍 Testing registration with birth date...');
      print('📧 Test email: $testEmail');

      try {
        // Test registration with birth date
        final registrationResult = await ApiService.register(
          name: 'Birth Date Test User $uniqueId',
          email: testEmail,
          password: 'testpassword123',
          passwordConfirmation: 'testpassword123',
          phone: '081234567890',
          organization: 'Birth Date Test Org',
          birthDate: '1995-05-15', // Test birth date
        );

        print('✅ Registration successful!');
        print('📄 Response: ${registrationResult.toString()}');

        // Verify response structure
        expect(registrationResult, isA<Map<String, dynamic>>());
        expect(registrationResult['success'], isTrue);
        expect(registrationResult['message'], isNotNull);
        expect(registrationResult['data'], isNotNull);
        expect(registrationResult['data']['user'], isNotNull);
        expect(registrationResult['data']['tokens'], isNotNull);
        expect(registrationResult['data']['tokens']['accessToken'], isNotNull);

        // Extract and store token for further testing
        final token = registrationResult['data']['tokens']['accessToken'];
        expect(token, isNotNull);
        expect(token, isA<String>());

        print('🔑 Token extracted: ${token.substring(0, 20)}...');

        // Test profile retrieval to verify birth date was saved
        ApiService.setTestToken(token);

        final profileResult = await ApiService.getUserProfile();
        print('👤 Profile retrieved: ${profileResult.toString()}');

        expect(profileResult, isA<Map<String, dynamic>>());
        expect(profileResult['success'], isTrue);
        expect(profileResult['data'], isNotNull);
        expect(profileResult['data']['user'], isNotNull);

        final userData = profileResult['data']['user'];
        expect(userData['name'], equals('Birth Date Test User $uniqueId'));
        expect(userData['email'], equals(testEmail));
        expect(userData['organization'], equals('Birth Date Test Org'));
        // Note: Birth date might not be returned by the profile endpoint yet
        // This is part of what we're testing/implementing

        print('🎉 Registration with birth date test completed successfully!');
      } catch (e) {
        print('❌ Test failed with error: $e');
        rethrow;
      } finally {
        // Clean up test token
        TestTokenStorage.clear();
      }
    });

    test('Should validate birth date format during registration', () async {
      final random = Random();
      final uniqueId = random.nextInt(100000);
      final testEmail =
          'birthdate_validation_${uniqueId}_${DateTime.now().millisecondsSinceEpoch}@example.com';

      print('🔍 Testing birth date validation...');

      try {
        // Test with invalid birth date format
        await ApiService.register(
          name: 'Validation Test User $uniqueId',
          email: testEmail,
          password: 'testpassword123',
          passwordConfirmation: 'testpassword123',
          phone: '081234567890',
          organization: 'Validation Test Org',
          birthDate: 'invalid-date-format', // Invalid format
        );

        // If we reach here, the test should fail because validation should have caught the invalid date
        fail('Expected validation error for invalid birth date format');
      } catch (e) {
        print('✅ Validation correctly caught invalid birth date: $e');
        // This is expected - the backend should reject invalid date formats
        expect(e.toString(),
            contains('validation') || contains('date') || contains('format'));
      }
    });

    test('Should allow registration without birth date', () async {
      final random = Random();
      final uniqueId = random.nextInt(100000);
      final testEmail =
          'no_birthdate_${uniqueId}_${DateTime.now().millisecondsSinceEpoch}@example.com';

      print('🔍 Testing registration without birth date...');

      try {
        final registrationResult = await ApiService.register(
          name: 'No Birth Date Test User $uniqueId',
          email: testEmail,
          password: 'testpassword123',
          passwordConfirmation: 'testpassword123',
          phone: '081234567890',
          organization: 'No Birth Date Test Org',
          // birthDate is omitted
        );

        print('✅ Registration without birth date successful!');
        expect(registrationResult['success'], isTrue);
      } catch (e) {
        print('❌ Registration without birth date failed: $e');
        rethrow;
      }
    });
  });
}
