// test/helpers/test_helpers.dart

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:astacala_rescue_mobile/cubits/auth/auth_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/auth/auth_state.dart';
import 'package:astacala_rescue_mobile/cubits/report/report_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/report/report_state.dart';
import 'package:astacala_rescue_mobile/cubits/profile/profile_cubit.dart';
import 'package:astacala_rescue_mobile/cubits/profile/profile_state.dart';
import 'package:astacala_rescue_mobile/services/api_service.dart';
import 'mock_data.dart';

/// Core testing utilities for Astacala Rescue Mobile
class TestHelpers {
  /// Creates a test widget with all necessary providers
  static Widget createTestApp({
    required Widget child,
    AuthCubit? authCubit,
    ReportCubit? reportCubit,
    ProfileCubit? profileCubit,
  }) {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider<AuthCubit>(
            create: (_) => authCubit ?? MockAuthCubit(),
          ),
          BlocProvider<ReportCubit>(
            create: (_) => reportCubit ?? MockReportCubit(),
          ),
          BlocProvider<ProfileCubit>(
            create: (_) => profileCubit ?? MockProfileCubit(),
          ),
        ],
        child: child,
      ),
    );
  }

  /// Pumps a widget and waits for all animations to complete
  static Future<void> pumpAndSettle(WidgetTester tester, Widget widget) async {
    await tester.pumpWidget(widget);
    await tester.pumpAndSettle();
  }

  /// Finds a widget by its text content
  static Finder findByText(String text) {
    return find.text(text);
  }

  /// Finds a widget by its key
  static Finder findByKey(String key) {
    return find.byKey(Key(key));
  }

  /// Finds a widget by its type
  static Finder findByType<T>() {
    return find.byType(T);
  }

  /// Taps a widget and pumps the frame
  static Future<void> tapAndPump(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pump();
  }

  /// Enters text into a text field
  static Future<void> enterText(
      WidgetTester tester, Finder finder, String text) async {
    await tester.enterText(finder, text);
    await tester.pump();
  }

  /// Scrolls to find a widget in a scrollable
  static Future<void> scrollToFind(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(finder, 500.0);
  }

  /// Verifies that a widget exists
  static void expectToFind(Finder finder) {
    expect(finder, findsOneWidget);
  }

  /// Verifies that a widget does not exist
  static void expectNotToFind(Finder finder) {
    expect(finder, findsNothing);
  }

  /// Verifies that multiple widgets exist
  static void expectToFindMultiple(Finder finder, int count) {
    expect(finder, findsNWidgets(count));
  }

  /// Waits for a specific condition to be true
  static Future<void> waitFor(WidgetTester tester, Finder finder,
      {Duration timeout = const Duration(seconds: 5)}) async {
    final stopwatch = Stopwatch()..start();

    while (stopwatch.elapsed < timeout) {
      await tester.pump();
      if (tester.any(finder)) {
        return;
      }
      await Future.delayed(const Duration(milliseconds: 100));
    }

    throw TimeoutException('Widget not found within timeout', timeout);
  }

  /// Simulates device back button press
  static Future<void> pressBackButton(WidgetTester tester) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/navigation',
      null,
      (data) {},
    );
  }

  /// Creates a mock authenticated state for testing
  static void setUpAuthenticatedUser() {
    // Mock user is already logged in for tests
  }

  /// Creates a mock unauthenticated state for testing
  static void setUpUnauthenticatedUser() {
    // Mock user is not logged in for tests
  }

  /// Ensures backend server is running for integration tests
  static Future<void> ensureBackendRunning() async {
    // For now, this is a placeholder - in a real test environment,
    // you might want to check if the server is responding
    await Future.delayed(const Duration(milliseconds: 100));
  }

  /// Authenticates a test user and returns the token
  static Future<String> authenticateTestUser() async {
    print('DEBUG: Starting authenticateTestUser...');

    // List of possible test user emails to try
    final testEmails = [
      'test@example.com',
      'testuser@example.com',
      'admin@example.com',
    ];

    for (final email in testEmails) {
      try {
        print(
            'DEBUG: Attempting raw HTTP login with $email (bypassing ApiService.login)...');

        // Make raw HTTP request to avoid SharedPreferences issues in tests
        final url = Uri.parse('http://127.0.0.1:8000/api/auth/login');
        final headers = {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'Astacala-Rescue-Mobile/1.0.0 (Flutter; Dart)',
        };

        final body = jsonEncode({
          'email': email,
          'password': 'password123',
        });

        print('DEBUG: Sending login request to $url');
        print('DEBUG: Request body: $body');

        final response = await http.post(url, headers: headers, body: body);

        print('DEBUG: Response status: ${response.statusCode}');
        print('DEBUG: Response body: ${response.body}');

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body) as Map<String, dynamic>;

          // Extract token directly from the login response
          if (data['success'] == true &&
              data['data'] != null &&
              data['data']['tokens'] != null &&
              data['data']['tokens']['accessToken'] != null) {
            final token = data['data']['tokens']['accessToken'] as String;
            print('DEBUG: ✅ SUCCESS with $email - Token extracted: $token');

            // Set the token directly in the API service for future requests
            ApiService.setTestToken(token);

            return token;
          } else {
            print(
                'DEBUG: ❌ Login successful but no token in response: ${data.toString()}');
          }
        } else {
          print(
              'DEBUG: ❌ Login failed for $email with status ${response.statusCode}: ${response.body}');
        }
      } catch (e) {
        print('DEBUG: ❌ Error with $email: $e');
      }
    }

    throw Exception(
        'Authentication failed: Unable to login with any test credentials');
  }

  /// Cleans up test data after tests complete
  static Future<void> cleanupTestData() async {
    // Placeholder for cleanup logic
    await Future.delayed(const Duration(milliseconds: 100));
  }
}

/// Mock Cubits for testing
class MockAuthCubit extends AuthCubit {
  @override
  Future<void> login(String emailOrUsername, String password) async {
    // Mock login implementation
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AuthSuccess());
  }

  @override
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phone,
    String? organization,
    String? birthDate,
  }) async {
    // Mock register implementation
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(AuthSuccess());
  }

  @override
  Future<void> logout() async {
    // Mock logout implementation
    emit(AuthLoading());
    await Future.delayed(const Duration(milliseconds: 300));
    emit(AuthInitial());
  }
}

class MockReportCubit extends ReportCubit {
  @override
  Future<void> submitReport(dynamic data) async {
    // Mock report submission
    emit(ReportSubmissionLoading());
    await Future.delayed(const Duration(milliseconds: 1000));
    emit(ReportSubmissionSuccess());
  }

  @override
  Future<void> fetchDashboardStats() async {
    // Mock dashboard stats
    emit(DashboardStatsLoaded({'total_reports': 10, 'pending_reports': 2}));
  }
}

class MockProfileCubit extends ProfileCubit {
  @override
  Future<void> fetchUserProfile() async {
    // Mock profile fetch
    emit(ProfileLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(ProfileLoaded(MockData.testUserProfile));
  }

  @override
  Future<void> updateUserProfile(dynamic profile) async {
    // Mock profile update
    emit(ProfileLoading());
    await Future.delayed(const Duration(milliseconds: 500));
    emit(ProfileUpdateSuccess());
  }
}

/// Custom exceptions for testing
class TimeoutException implements Exception {
  final String message;
  final Duration timeout;

  const TimeoutException(this.message, this.timeout);

  @override
  String toString() => 'TimeoutException: $message (timeout: $timeout)';
}
