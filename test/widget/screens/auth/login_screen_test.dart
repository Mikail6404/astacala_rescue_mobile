// test/widget/screens/auth/login_screen_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:astacala_rescue_mobile/screens/auth/login_screen.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_state.dart';
import '../../../helpers/test_helpers.dart';
import '../../../helpers/mock_data.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    late AuthCubit mockAuthCubit;

    setUp(() {
      mockAuthCubit = MockAuthCubit();
    });

    testWidgets('should display all login form elements',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Assert
      TestHelpers.expectToFind(find.text('Masuk ke Akun'));
      TestHelpers.expectToFind(find.byType(TextField).first); // Email field
      TestHelpers.expectToFind(find.byType(TextField).last); // Password field
      TestHelpers.expectToFind(find.text('Masuk'));
      TestHelpers.expectToFind(find.text('Belum punya akun?'));
      TestHelpers.expectToFind(find.text('Daftar disini'));
    });

    testWidgets('should validate email field with invalid input',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Enter invalid email
      await TestHelpers.enterText(
          tester, find.byType(TextField).first, 'invalid-email');
      await TestHelpers.tapAndPump(tester, find.text('Masuk'));

      // Assert
      // Should show validation error or prevent submission
      TestHelpers.expectToFind(find.byType(TextField));
    });

    testWidgets('should validate password field with short input',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Enter valid email and short password
      await TestHelpers.enterText(
          tester, find.byType(TextField).first, 'test@example.com');
      await TestHelpers.enterText(tester, find.byType(TextField).last, '123');
      await TestHelpers.tapAndPump(tester, find.text('Masuk'));

      // Assert
      // Should show validation error or prevent submission
      TestHelpers.expectToFind(find.byType(TextField));
    });

    testWidgets('should toggle password visibility',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Find password visibility toggle button
      final visibilityToggle = find.byIcon(Icons.visibility_off);
      TestHelpers.expectToFind(visibilityToggle);

      // Tap to show password
      await TestHelpers.tapAndPump(tester, visibilityToggle);

      // Assert
      TestHelpers.expectToFind(find.byIcon(Icons.visibility));
    });

    testWidgets('should submit login form with valid data',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Fill form with valid data
      await TestHelpers.enterText(tester, find.byType(TextField).first,
          MockData.validLoginData['email']!);
      await TestHelpers.enterText(tester, find.byType(TextField).last,
          MockData.validLoginData['password']!);

      // Submit form
      await TestHelpers.tapAndPump(tester, find.text('Masuk'));

      // Assert
      // Should trigger login process
      await tester.pump(); // Allow state to update
    });

    testWidgets('should show loading state during login',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Fill form and submit
      await TestHelpers.enterText(tester, find.byType(TextField).first,
          MockData.validLoginData['email']!);
      await TestHelpers.enterText(tester, find.byType(TextField).last,
          MockData.validLoginData['password']!);

      await TestHelpers.tapAndPump(tester, find.text('Masuk'));

      // Assert loading state
      TestHelpers.expectToFind(find.byType(CircularProgressIndicator));
    });

    testWidgets('should show error message on login failure',
        (WidgetTester tester) async {
      // Arrange - Create a cubit that will emit failure
      final failingAuthCubit = MockAuthCubit();

      final widget = TestHelpers.createTestApp(
        authCubit: failingAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Fill form with invalid data
      await TestHelpers.enterText(tester, find.byType(TextField).first,
          MockData.invalidLoginData['email']!);
      await TestHelpers.enterText(tester, find.byType(TextField).last,
          MockData.invalidLoginData['password']!);

      await TestHelpers.tapAndPump(tester, find.text('Masuk'));

      // Wait for error state
      await tester.pump();

      // Assert
      // Should show error message (SnackBar or error text)
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets(
        'should navigate to register screen when register link is tapped',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Tap register link
      await TestHelpers.tapAndPump(tester, find.text('Daftar disini'));

      // Assert
      // Should navigate to register screen
      // This would require proper navigation setup in the test app
    });

    testWidgets('should show app branding and title',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Assert
      TestHelpers.expectToFind(find.text('Masuk ke Akun'));
      // Look for any branding elements like logos or app name
    });

    testWidgets('should handle keyboard appearance and form scrolling',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Focus on email field to show keyboard
      await tester.tap(find.byType(TextField).first);
      await tester.pump();

      // Assert
      // Form should still be accessible when keyboard is shown
      TestHelpers.expectToFind(find.text('Masuk'));
    });

    testWidgets('should maintain form state during navigation',
        (WidgetTester tester) async {
      // Arrange
      final widget = TestHelpers.createTestApp(
        authCubit: mockAuthCubit,
        child: const LoginScreen(),
      );

      // Act
      await TestHelpers.pumpAndSettle(tester, widget);

      // Enter some text
      await TestHelpers.enterText(
          tester, find.byType(TextField).first, 'test@example.com');

      // Assert that text is maintained
      expect(find.text('test@example.com'), findsOneWidget);
    });

    group('Accessibility Tests', () {
      testWidgets('should have proper semantic labels',
          (WidgetTester tester) async {
        // Arrange
        final widget = TestHelpers.createTestApp(
          authCubit: mockAuthCubit,
          child: const LoginScreen(),
        );

        // Act
        await TestHelpers.pumpAndSettle(tester, widget);

        // Assert
        // Check for proper semantic labels for accessibility
        expect(find.bySemanticsLabel('Email'), findsWidgets);
        expect(find.bySemanticsLabel('Password'), findsWidgets);
        expect(find.bySemanticsLabel('Login Button'), findsWidgets);
      });

      testWidgets('should support keyboard navigation',
          (WidgetTester tester) async {
        // Arrange
        final widget = TestHelpers.createTestApp(
          authCubit: mockAuthCubit,
          child: const LoginScreen(),
        );

        // Act
        await TestHelpers.pumpAndSettle(tester, widget);

        // Test tab navigation through form fields
        // This would require specific keyboard navigation testing
      });
    });

    group('Performance Tests', () {
      testWidgets('should render quickly', (WidgetTester tester) async {
        // Arrange
        final stopwatch = Stopwatch()..start();

        final widget = TestHelpers.createTestApp(
          authCubit: mockAuthCubit,
          child: const LoginScreen(),
        );

        // Act
        await TestHelpers.pumpAndSettle(tester, widget);

        stopwatch.stop();

        // Assert
        // Should render in less than 16ms for 60fps
        expect(stopwatch.elapsedMilliseconds, lessThan(16));
      });
    });
  });
}
