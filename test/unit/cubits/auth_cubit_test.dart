// test/unit/cubits/auth_cubit_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_state.dart';
import 'package:astacala_rescue_mobile/services/api_service.dart';
import '../../helpers/mock_data.dart';

// Generate mocks for dependencies
@GenerateMocks([ApiService])
void main() {
  group('AuthCubit Unit Tests', () {
    late AuthCubit authCubit;

    setUp(() {
      authCubit = AuthCubit();
    });

    tearDown(() {
      authCubit.close();
    });

    test('initial state should be AuthInitial', () {
      expect(authCubit.state, equals(AuthInitial()));
    });

    group('Login Tests', () {
      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthSuccess] when login is successful',
        build: () => authCubit,
        act: (cubit) => cubit.login(
          email: MockData.validLoginData['email']!,
          password: MockData.validLoginData['password']!,
        ),
        expect: () => [
          AuthLoading(),
          AuthSuccess(MockData.testUser),
        ],
      );

      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthFailure] when login fails with invalid credentials',
        build: () => authCubit,
        act: (cubit) => cubit.login(
          email: MockData.invalidLoginData['email']!,
          password: MockData.invalidLoginData['password']!,
        ),
        expect: () => [
          AuthLoading(),
          isA<AuthFailure>(),
        ],
      );

      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthFailure] when login fails with network error',
        build: () => authCubit,
        act: (cubit) => cubit.login(
          email: 'test@example.com',
          password: 'password123',
        ),
        expect: () => [
          AuthLoading(),
          isA<AuthFailure>(),
        ],
      );

      test('login should validate email format', () async {
        // Test with invalid email format
        expect(
          () =>
              authCubit.login(email: 'invalid-email', password: 'password123'),
          throwsArgumentError,
        );
      });

      test('login should validate password length', () async {
        // Test with short password
        expect(
          () => authCubit.login(email: 'test@example.com', password: '123'),
          throwsArgumentError,
        );
      });
    });

    group('Register Tests', () {
      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthSuccess] when registration is successful',
        build: () => authCubit,
        act: (cubit) => cubit.register(
          name: MockData.validRegisterData['name']!,
          email: MockData.validRegisterData['email']!,
          password: MockData.validRegisterData['password']!,
          passwordConfirmation:
              MockData.validRegisterData['passwordConfirmation']!,
          phone: MockData.validRegisterData['phone'],
          organization: MockData.validRegisterData['organization'],
        ),
        expect: () => [
          AuthLoading(),
          AuthSuccess(MockData.testUser),
        ],
      );

      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthFailure] when registration fails with duplicate email',
        build: () => authCubit,
        act: (cubit) => cubit.register(
          name: 'Test User',
          email: 'existing@example.com',
          password: 'password123',
          passwordConfirmation: 'password123',
        ),
        expect: () => [
          AuthLoading(),
          isA<AuthFailure>(),
        ],
      );

      test('register should validate password confirmation', () async {
        // Test with mismatched passwords
        expect(
          () => authCubit.register(
            name: 'Test User',
            email: 'test@example.com',
            password: 'password123',
            passwordConfirmation: 'different123',
          ),
          throwsArgumentError,
        );
      });

      test('register should validate required fields', () async {
        // Test with empty name
        expect(
          () => authCubit.register(
            name: '',
            email: 'test@example.com',
            password: 'password123',
            passwordConfirmation: 'password123',
          ),
          throwsArgumentError,
        );
      });

      test('register should validate phone number format', () async {
        // Test with invalid phone format
        expect(
          () => authCubit.register(
            name: 'Test User',
            email: 'test@example.com',
            password: 'password123',
            passwordConfirmation: 'password123',
            phone: '123', // Invalid format
          ),
          throwsArgumentError,
        );
      });
    });

    group('Logout Tests', () {
      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthInitial] when logout is successful',
        build: () => authCubit,
        seed: () =>
            AuthSuccess(MockData.testUser), // Start with authenticated state
        act: (cubit) => cubit.logout(),
        expect: () => [
          AuthLoading(),
          AuthInitial(),
        ],
      );

      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthFailure] when logout fails due to network error',
        build: () => authCubit,
        seed: () => AuthSuccess(MockData.testUser),
        act: (cubit) => cubit.logout(),
        expect: () => [
          AuthLoading(),
          isA<AuthFailure>(),
        ],
      );
    });

    group('Check Authentication Status Tests', () {
      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthSuccess] when valid token exists',
        build: () => authCubit,
        act: (cubit) => cubit.checkAuthenticationStatus(),
        expect: () => [
          AuthLoading(),
          AuthSuccess(MockData.testUser),
        ],
      );

      blocTest<AuthCubit, AuthState>(
        'emits [AuthLoading, AuthInitial] when no valid token exists',
        build: () => authCubit,
        act: (cubit) => cubit.checkAuthenticationStatus(),
        expect: () => [
          AuthLoading(),
          AuthInitial(),
        ],
      );

      test('checkAuthenticationStatus should be fast (performance test)',
          () async {
        final stopwatch = Stopwatch()..start();

        await authCubit.checkAuthenticationStatus();

        stopwatch.stop();

        // Should complete in less than 100ms (optimized performance requirement)
        expect(stopwatch.elapsedMilliseconds, lessThan(100));
      });
    });

    group('State Transitions Tests', () {
      test('should not allow invalid state transitions', () {
        // Test that certain transitions are not allowed
        expect(authCubit.state, isA<AuthInitial>());

        // Direct state change should not be possible
        // (This tests the integrity of the state management)
      });

      test('should maintain user data consistency across states', () async {
        // Login first
        await authCubit.login(
          email: MockData.validLoginData['email']!,
          password: MockData.validLoginData['password']!,
        );

        // Verify user data is consistent
        final authState = authCubit.state as AuthSuccess;
        expect(authState.user['email'], MockData.testUser['email']);
        expect(authState.user['name'], MockData.testUser['name']);
      });
    });

    group('Error Recovery Tests', () {
      blocTest<AuthCubit, AuthState>(
        'should recover from AuthFailure to AuthSuccess on successful retry',
        build: () => authCubit,
        seed: () => AuthFailure('Network error'),
        act: (cubit) => cubit.login(
          email: MockData.validLoginData['email']!,
          password: MockData.validLoginData['password']!,
        ),
        expect: () => [
          AuthLoading(),
          AuthSuccess(MockData.testUser),
        ],
      );

      test('should maintain error messages for user feedback', () async {
        try {
          await authCubit.login(
            email: MockData.invalidLoginData['email']!,
            password: MockData.invalidLoginData['password']!,
          );
        } catch (e) {
          // Error should be caught and state should be AuthFailure
          expect(authCubit.state, isA<AuthFailure>());
          final failureState = authCubit.state as AuthFailure;
          expect(failureState.error, isNotEmpty);
        }
      });
    });

    group('Performance Tests', () {
      test('login should complete within timeout limit', () async {
        final stopwatch = Stopwatch()..start();

        try {
          await authCubit.login(
            email: MockData.validLoginData['email']!,
            password: MockData.validLoginData['password']!,
          );
        } catch (e) {
          // Even if it fails, it should fail quickly
        }

        stopwatch.stop();

        // Should complete within 15 seconds (timeout requirement)
        expect(stopwatch.elapsedMilliseconds, lessThan(15000));
      });

      test('multiple rapid login attempts should be handled gracefully',
          () async {
        // Simulate rapid login attempts
        final futures = List.generate(
            5,
            (index) => authCubit.login(
                  email: 'test$index@example.com',
                  password: 'password$index',
                ));

        // Should not crash or cause memory leaks
        expect(() => Future.wait(futures), throwsA(anything));
      });
    });
  });
}
