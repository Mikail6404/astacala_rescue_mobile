// test/e2e/user_onboarding_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:astacala_rescue_mobile/main.dart' as app;
import '../helpers/test_helpers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('User Onboarding E2E Tests', () {
    testWidgets('Complete new user onboarding flow',
        (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Test Step 1: Welcome Screen
      await _testWelcomeScreen(tester);

      // Test Step 2: Registration
      await _testUserRegistration(tester);

      // Test Step 3: First Login Experience
      await _testFirstLoginExperience(tester);

      // Test Step 4: Home Screen Orientation
      await _testHomeScreenOrientation(tester);

      // Test Step 5: Profile Setup
      await _testProfileSetup(tester);

      // Test Step 6: First Report Creation
      await _testFirstReportCreation(tester);
    });

    testWidgets('Returning user login flow', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Test returning user login
      await _testReturningUserLogin(tester);

      // Verify user is taken directly to home screen
      await _verifyHomeScreenAccess(tester);
    });

    testWidgets('User registration validation flow',
        (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Test registration with various invalid inputs
      await _testRegistrationValidation(tester);
    });
  });
}

/// Test the welcome screen experience
Future<void> _testWelcomeScreen(WidgetTester tester) async {
  print('Testing Welcome Screen...');

  // Should show welcome screen with app branding
  TestHelpers.expectToFind(find.text('Astacala Rescue'));
  TestHelpers.expectToFind(find.text('Sistem Tanggap Darurat Terpadu'));

  // Should show feature highlights
  TestHelpers.expectToFind(find.text('Cepat Tanggap'));
  TestHelpers.expectToFind(find.text('Real-time'));
  TestHelpers.expectToFind(find.text('Terpadu'));

  // Should show login and register buttons
  TestHelpers.expectToFind(find.text('Masuk'));
  TestHelpers.expectToFind(find.text('Daftar Akun'));

  // Navigate to registration
  await TestHelpers.tapAndPump(tester, find.text('Daftar Akun'));
  await tester.pumpAndSettle();
}

/// Test user registration process
Future<void> _testUserRegistration(WidgetTester tester) async {
  print('Testing User Registration...');

  // Should be on registration screen
  TestHelpers.expectToFind(find.text('Daftar Akun'));

  // Generate unique email for testing
  final uniqueEmail =
      'e2e_test_${DateTime.now().millisecondsSinceEpoch}@example.com';

  // Fill registration form
  final nameField = find.byKey(const Key('name_field'));
  final emailField = find.byKey(const Key('email_field'));
  final passwordField = find.byKey(const Key('password_field'));
  final confirmPasswordField = find.byKey(const Key('confirm_password_field'));

  await TestHelpers.enterText(tester, nameField, 'E2E Test User');
  await TestHelpers.enterText(tester, emailField, uniqueEmail);
  await TestHelpers.enterText(tester, passwordField, 'password123');
  await TestHelpers.enterText(tester, confirmPasswordField, 'password123');

  // Optional fields
  final phoneField = find.byKey(const Key('phone_field'));
  final organizationField = find.byKey(const Key('organization_field'));

  if (tester.any(phoneField)) {
    await TestHelpers.enterText(tester, phoneField, '+628123456789');
  }

  if (tester.any(organizationField)) {
    await TestHelpers.enterText(
        tester, organizationField, 'E2E Test Organization');
  }

  // Submit registration
  await TestHelpers.tapAndPump(tester, find.text('Daftar'));

  // Wait for registration to complete
  await TestHelpers.waitFor(tester, find.text('Beranda'),
      timeout: const Duration(seconds: 10));
}

/// Test first login experience after registration
Future<void> _testFirstLoginExperience(WidgetTester tester) async {
  print('Testing First Login Experience...');

  // Should be automatically logged in after registration
  // Should show home screen
  TestHelpers.expectToFind(find.text('Beranda'));

  // Should show welcome message for new user
  TestHelpers.expectToFind(find.text('Hai, Sobat Relawan'));
  TestHelpers.expectToFind(find.text('Siap membantu kapan saja'));

  // Should show basic statistics (even if zero/mock data)
  TestHelpers.expectToFind(find.text('Laporan Aktif'));
  TestHelpers.expectToFind(find.text('Tim Siaga'));
}

/// Test home screen orientation for new users
Future<void> _testHomeScreenOrientation(WidgetTester tester) async {
  print('Testing Home Screen Orientation...');

  // Test navigation through main tabs

  // 1. Home tab (already here)
  TestHelpers.expectToFind(find.text('Beranda'));

  // 2. Report tab
  await TestHelpers.tapAndPump(tester, find.text('Pelaporan'));
  await tester.pumpAndSettle();
  TestHelpers.expectToFind(find.text('Informasi Tim'));

  // 3. Account tab
  await TestHelpers.tapAndPump(tester, find.text('Akun'));
  await tester.pumpAndSettle();
  TestHelpers.expectToFind(find.text('UcupAlamsyah')); // Default profile name

  // Return to home
  await TestHelpers.tapAndPump(tester, find.text('Beranda'));
  await tester.pumpAndSettle();
}

/// Test profile setup for new users
Future<void> _testProfileSetup(WidgetTester tester) async {
  print('Testing Profile Setup...');

  // Navigate to account screen
  await TestHelpers.tapAndPump(tester, find.text('Akun'));
  await tester.pumpAndSettle();

  // Tap Edit Profile
  await TestHelpers.tapAndPump(tester, find.text('Edit Profil'));
  await tester.pumpAndSettle();

  // Should be on edit profile screen
  TestHelpers.expectToFind(find.text('Edit Akun Profil'));

  // Fill additional profile information
  final fullNameField = find.byKey(const Key('full_name_field'));
  final phoneField = find.byKey(const Key('phone_field'));
  final addressField = find.byKey(const Key('address_field'));

  if (tester.any(fullNameField)) {
    await TestHelpers.enterText(tester, fullNameField, 'E2E Test Full Name');
  }

  if (tester.any(phoneField)) {
    await TestHelpers.enterText(tester, phoneField, '+628123456789');
  }

  if (tester.any(addressField)) {
    await TestHelpers.enterText(
        tester, addressField, 'E2E Test Address, Jakarta');
  }

  // Save profile
  await TestHelpers.tapAndPump(tester, find.text('Simpan Perubahan'));

  // Wait for save to complete
  await tester.pump(const Duration(seconds: 2));

  // Should return to account screen
  TestHelpers.expectToFind(find.text('Akun'));
}

/// Test first report creation experience
Future<void> _testFirstReportCreation(WidgetTester tester) async {
  print('Testing First Report Creation...');

  // Navigate to report screen
  await TestHelpers.tapAndPump(tester, find.text('Pelaporan'));
  await tester.pumpAndSettle();

  // Should be on report wizard
  TestHelpers.expectToFind(find.text('Informasi Tim'));

  // Step 1: Team Information
  final teamNameField = find.byKey(const Key('team_name_field'));
  await TestHelpers.enterText(tester, teamNameField, 'E2E Test Team Alpha');

  await TestHelpers.tapAndPump(tester, find.text('Lanjut'));
  await tester.pumpAndSettle();

  // Step 2: Disaster Information
  TestHelpers.expectToFind(find.text('Informasi Bencana'));

  // Select disaster type
  await TestHelpers.tapAndPump(tester, find.text('Gempa Bumi'));

  // Select severity
  await TestHelpers.tapAndPump(tester, find.text('Tinggi'));

  // Add description
  final descriptionField = find.byKey(const Key('disaster_description_field'));
  await TestHelpers.enterText(
      tester, descriptionField, 'E2E Test Disaster Description');

  await TestHelpers.tapAndPump(tester, find.text('Lanjut'));
  await tester.pumpAndSettle();

  // Step 3: Location Selection
  TestHelpers.expectToFind(find.text('Pilih Lokasi'));

  // For E2E test, use current location or default location
  if (tester.any(find.text('Gunakan Lokasi Saat Ini'))) {
    await TestHelpers.tapAndPump(tester, find.text('Gunakan Lokasi Saat Ini'));
    await tester.pump(const Duration(seconds: 2)); // Wait for location
  }

  await TestHelpers.tapAndPump(tester, find.text('Lanjut'));
  await tester.pumpAndSettle();

  // Step 4: Photo Upload (Skip for E2E test)
  TestHelpers.expectToFind(find.text('Tambah Foto'));

  await TestHelpers.tapAndPump(tester, find.text('Lanjut'));
  await tester.pumpAndSettle();

  // Step 5: Review and Submit
  TestHelpers.expectToFind(find.text('Tinjau Laporan'));

  // Verify entered information is displayed
  TestHelpers.expectToFind(find.text('E2E Test Team Alpha'));
  TestHelpers.expectToFind(find.text('Gempa Bumi'));

  // Submit report
  await TestHelpers.tapAndPump(tester, find.text('Kirim Laporan'));

  // Wait for submission
  await TestHelpers.waitFor(tester, find.text('Laporan berhasil dikirim'),
      timeout: const Duration(seconds: 10));

  // Should return to home or show success message
  await tester.pump(const Duration(seconds: 2));
}

/// Test returning user login
Future<void> _testReturningUserLogin(WidgetTester tester) async {
  print('Testing Returning User Login...');

  // Should be on welcome screen
  TestHelpers.expectToFind(find.text('Masuk'));

  // Navigate to login
  await TestHelpers.tapAndPump(tester, find.text('Masuk'));
  await tester.pumpAndSettle();

  // Should be on login screen
  TestHelpers.expectToFind(find.text('Masuk ke Akun'));

  // Use existing test account
  final emailField = find.byType(TextField).first;
  final passwordField = find.byType(TextField).last;

  await TestHelpers.enterText(tester, emailField, 'test@example.com');
  await TestHelpers.enterText(tester, passwordField, 'password123');

  // Submit login
  await TestHelpers.tapAndPump(tester, find.text('Masuk'));

  // Wait for login to complete
  await TestHelpers.waitFor(tester, find.text('Beranda'),
      timeout: const Duration(seconds: 10));
}

/// Verify home screen access
Future<void> _verifyHomeScreenAccess(WidgetTester tester) async {
  print('Verifying Home Screen Access...');

  // Should be on home screen
  TestHelpers.expectToFind(find.text('Beranda'));
  TestHelpers.expectToFind(find.text('Hai, Sobat Relawan'));

  // Should have navigation tabs
  TestHelpers.expectToFind(find.text('Pelaporan'));
  TestHelpers.expectToFind(find.text('Akun'));

  // Should show quick actions
  TestHelpers.expectToFind(find.text('Laporkan Bencana'));
  TestHelpers.expectToFind(find.text('Lihat Peta'));
}

/// Test registration validation
Future<void> _testRegistrationValidation(WidgetTester tester) async {
  print('Testing Registration Validation...');

  // Navigate to registration
  await TestHelpers.tapAndPump(tester, find.text('Daftar Akun'));
  await tester.pumpAndSettle();

  // Test 1: Empty form submission
  await TestHelpers.tapAndPump(tester, find.text('Daftar'));
  await tester.pump();

  // Should show validation errors or prevent submission
  TestHelpers.expectToFind(
      find.text('Daftar Akun')); // Still on registration screen

  // Test 2: Invalid email format
  final emailField = find.byKey(const Key('email_field'));
  await TestHelpers.enterText(tester, emailField, 'invalid-email');
  await TestHelpers.tapAndPump(tester, find.text('Daftar'));
  await tester.pump();

  // Should show email validation error

  // Test 3: Password mismatch
  final passwordField = find.byKey(const Key('password_field'));
  final confirmPasswordField = find.byKey(const Key('confirm_password_field'));

  await TestHelpers.enterText(tester, passwordField, 'password123');
  await TestHelpers.enterText(tester, confirmPasswordField, 'different123');
  await TestHelpers.tapAndPump(tester, find.text('Daftar'));
  await tester.pump();

  // Should show password mismatch error

  // Test 4: Short password
  await TestHelpers.enterText(tester, passwordField, '123');
  await TestHelpers.enterText(tester, confirmPasswordField, '123');
  await TestHelpers.tapAndPump(tester, find.text('Daftar'));
  await tester.pump();

  // Should show password length error
}
