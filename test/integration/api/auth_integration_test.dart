// test/integration/api/auth_integration_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:astacala_rescue_mobile/services/api_service.dart';
import '../../helpers/mock_data.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Authentication API Integration Tests', () {
    setUpAll(() async {
      // Setup for integration tests
      // Ensure backend server is running at localhost:8000
    });

    group('User Registration Integration', () {
      testWidgets('should successfully register a new user with valid data',
          (WidgetTester tester) async {
        // Arrange
        final uniqueEmail =
            'test_${DateTime.now().millisecondsSinceEpoch}@example.com';

        // Act
        final result = await ApiService.register(
          name: 'Integration Test User',
          email: uniqueEmail,
          password: 'password123',
          passwordConfirmation: 'password123',
          phone: '+628123456789',
          organization: 'Test Organization',
        );

        // Assert
        expect(result['success'], true);
        expect(result['message'], contains('successfully'));
        expect(result['data']['user']['email'], uniqueEmail);
        expect(result['data']['tokens']['accessToken'], isNotNull);

        // Verify token is stored
        final storedToken = await ApiService.getAuthToken();
        expect(storedToken, isNotNull);
      });

      testWidgets('should fail to register with duplicate email',
          (WidgetTester tester) async {
        // Arrange - Use an email that should already exist
        const duplicateEmail = 'test@example.com';

        // Act & Assert
        expect(
          () => ApiService.register(
            name: 'Duplicate Test User',
            email: duplicateEmail,
            password: 'password123',
            passwordConfirmation: 'password123',
          ),
          throwsException,
        );
      });

      testWidgets('should fail to register with invalid data',
          (WidgetTester tester) async {
        // Act & Assert
        expect(
          () => ApiService.register(
            name: '', // Empty name
            email: 'invalid-email', // Invalid email format
            password: '123', // Too short password
            passwordConfirmation: '456', // Mismatched confirmation
          ),
          throwsException,
        );
      });
    });

    group('User Login Integration', () {
      testWidgets('should successfully login with valid credentials',
          (WidgetTester tester) async {
        // Arrange - First register a user, then login
        final uniqueEmail =
            'login_test_${DateTime.now().millisecondsSinceEpoch}@example.com';

        // Register user first
        await ApiService.register(
          name: 'Login Test User',
          email: uniqueEmail,
          password: 'password123',
          passwordConfirmation: 'password123',
        );

        // Clear any stored token
        await ApiService.clearAuthToken();

        // Act - Login with the registered user
        final result = await ApiService.login(
          email: uniqueEmail,
          password: 'password123',
        );

        // Assert
        expect(result['success'], true);
        expect(result['message'], contains('successful'));
        expect(result['data']['user']['email'], uniqueEmail);
        expect(result['data']['tokens']['accessToken'], isNotNull);

        // Verify token is stored
        final storedToken = await ApiService.getAuthToken();
        expect(storedToken, isNotNull);
      });

      testWidgets('should fail to login with invalid credentials',
          (WidgetTester tester) async {
        // Act & Assert
        expect(
          () => ApiService.login(
            email: 'nonexistent@example.com',
            password: 'wrongpassword',
          ),
          throwsException,
        );
      });

      testWidgets('should fail to login with empty credentials',
          (WidgetTester tester) async {
        // Act & Assert
        expect(
          () => ApiService.login(
            email: '',
            password: '',
          ),
          throwsException,
        );
      });
    });

    group('User Logout Integration', () {
      testWidgets('should successfully logout when authenticated',
          (WidgetTester tester) async {
        // Arrange - Login first
        final uniqueEmail =
            'logout_test_${DateTime.now().millisecondsSinceEpoch}@example.com';

        await ApiService.register(
          name: 'Logout Test User',
          email: uniqueEmail,
          password: 'password123',
          passwordConfirmation: 'password123',
        );

        // Act - Logout
        final result = await ApiService.logout();

        // Assert
        expect(result['success'], true);
        expect(result['message'], contains('successful'));

        // Verify token is cleared
        final storedToken = await ApiService.getAuthToken();
        expect(storedToken, isNull);
      });
    });

    group('Authentication Flow Integration', () {
      testWidgets('should complete full authentication cycle',
          (WidgetTester tester) async {
        // Arrange
        final uniqueEmail =
            'cycle_test_${DateTime.now().millisecondsSinceEpoch}@example.com';

        // Act & Assert - Full cycle test

        // 1. Register
        final registerResult = await ApiService.register(
          name: 'Cycle Test User',
          email: uniqueEmail,
          password: 'password123',
          passwordConfirmation: 'password123',
        );
        expect(registerResult['success'], true);

        // 2. Logout
        final logoutResult = await ApiService.logout();
        expect(logoutResult['success'], true);

        // 3. Login again
        final loginResult = await ApiService.login(
          email: uniqueEmail,
          password: 'password123',
        );
        expect(loginResult['success'], true);

        // 4. Final logout
        final finalLogoutResult = await ApiService.logout();
        expect(finalLogoutResult['success'], true);
      });
    });

    group('Token Management Integration', () {
      testWidgets('should handle token expiration gracefully',
          (WidgetTester tester) async {
        // This test would require backend support for token expiration
        // For now, we test token storage and retrieval

        // Arrange
        const testToken = 'test-jwt-token-12345';

        // Act - Store token
        await ApiService.setAuthToken(testToken);

        // Assert - Retrieve token
        final storedToken = await ApiService.getAuthToken();
        expect(storedToken, testToken);

        // Act - Clear token
        await ApiService.clearAuthToken();

        // Assert - Token should be null
        final clearedToken = await ApiService.getAuthToken();
        expect(clearedToken, isNull);
      });

      testWidgets('should include token in authenticated requests',
          (WidgetTester tester) async {
        // Arrange - Login first to get a valid token
        final uniqueEmail =
            'token_test_${DateTime.now().millisecondsSinceEpoch}@example.com';

        await ApiService.register(
          name: 'Token Test User',
          email: uniqueEmail,
          password: 'password123',
          passwordConfirmation: 'password123',
        );

        // Act - Make an authenticated request (profile fetch)
        final profileResult = await ApiService.getUserProfile();

        // Assert
        expect(profileResult['success'], true);
        expect(profileResult['data'], isNotNull);
      });
    });

    group('Performance Integration Tests', () {
      testWidgets('should complete authentication within performance limits',
          (WidgetTester tester) async {
        // Arrange
        final stopwatch = Stopwatch()..start();
        final uniqueEmail =
            'perf_test_${DateTime.now().millisecondsSinceEpoch}@example.com';

        // Act - Register
        await ApiService.register(
          name: 'Performance Test User',
          email: uniqueEmail,
          password: 'password123',
          passwordConfirmation: 'password123',
        );

        stopwatch.stop();

        // Assert - Should complete within 15 seconds (timeout requirement)
        expect(stopwatch.elapsedMilliseconds, lessThan(15000));
      });

      testWidgets('should handle concurrent authentication requests',
          (WidgetTester tester) async {
        // Arrange - Create multiple unique emails
        final emails = List.generate(
            3,
            (index) =>
                'concurrent_test_${DateTime.now().millisecondsSinceEpoch}_$index@example.com');

        // Act - Make concurrent registration requests
        final futures = emails
            .map((email) => ApiService.register(
                  name: 'Concurrent Test User',
                  email: email,
                  password: 'password123',
                  passwordConfirmation: 'password123',
                ))
            .toList();

        final results = await Future.wait(futures);

        // Assert - All should succeed
        for (final result in results) {
          expect(result['success'], true);
        }
      });
    });

    group('Error Handling Integration', () {
      testWidgets('should handle network timeout gracefully',
          (WidgetTester tester) async {
        // This test would require special backend setup to simulate timeout
        // For now, we test that our timeout mechanism works

        // The ApiService has a 15-second timeout configured
        // This test verifies that long requests don't hang indefinitely

        final stopwatch = Stopwatch()..start();

        try {
          // This should timeout if backend is down
          await ApiService.login(
            email: 'timeout@test.com',
            password: 'password123',
          );
        } catch (e) {
          // Expected to fail if backend is not available
        }

        stopwatch.stop();

        // Should fail within timeout period (not hang forever)
        expect(stopwatch.elapsedMilliseconds,
            lessThan(20000)); // Allow some buffer
      });

      testWidgets('should handle malformed server responses',
          (WidgetTester tester) async {
        // This would require special backend endpoint that returns malformed JSON
        // Implementation depends on backend supporting test endpoints
      });
    });
  });
}
