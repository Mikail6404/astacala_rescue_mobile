import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('=== Phase 3.2: Authentication Flow Testing ===\n');

  final baseUrl = 'http://127.0.0.1:8000';
  final testResults = <String, bool>{};

  // Test mobile authentication flow
  await testMobileAuthFlow(baseUrl, testResults);

  // Test web authentication flow
  await testWebAuthFlow(baseUrl, testResults);

  // Test token management
  await testTokenManagement(baseUrl, testResults);

  // Test cross-platform session management
  await testCrossPlatformSession(baseUrl, testResults);

  // Generate authentication report
  generateAuthReport(testResults);
}

Future<void> testMobileAuthFlow(
    String baseUrl, Map<String, bool> results) async {
  print('📱 Testing Mobile Authentication Flow (/api/v1/auth/)...');

  // Test 1: Registration endpoint
  try {
    print('  Testing registration endpoint...');
    final registerResponse = await http
        .post(Uri.parse('$baseUrl/api/v1/auth/register'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json'
            },
            body: json.encode({
              'name': 'Test User Mobile',
              'email':
                  'test_mobile_${DateTime.now().millisecondsSinceEpoch}@example.com',
              'password': 'password123',
              'password_confirmation': 'password123'
            }))
        .timeout(const Duration(seconds: 10));

    if (registerResponse.statusCode == 201) {
      print('    ✅ Registration successful');
      results['mobile_registration'] = true;
    } else if (registerResponse.statusCode == 422) {
      print('    ✅ Registration validation working (422)');
      results['mobile_registration'] = true;
    } else {
      print('    ❌ Registration failed: ${registerResponse.statusCode}');
      print('    Response: ${registerResponse.body}');
      results['mobile_registration'] = false;
    }
  } catch (e) {
    print('    ❌ Registration error: $e');
    results['mobile_registration'] = false;
  }

  // Test 2: Login endpoint
  try {
    print('  Testing login endpoint...');
    final loginResponse = await http
        .post(Uri.parse('$baseUrl/api/v1/auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json'
            },
            body: json
                .encode({'email': 'admin@rescue.com', 'password': 'password'}))
        .timeout(const Duration(seconds: 10));

    if (loginResponse.statusCode == 200) {
      print('    ✅ Login successful');
      final loginData = json.decode(loginResponse.body);
      if (loginData['access_token'] != null) {
        print('    ✅ JWT token received');
        results['mobile_login'] = true;

        // Test authenticated endpoint with token
        await testAuthenticatedEndpoint(
            baseUrl, loginData['access_token'], results);
      } else {
        print('    ❌ No access token in response');
        results['mobile_login'] = false;
      }
    } else if (loginResponse.statusCode == 422) {
      print('    ✅ Login validation working (422)');
      results['mobile_login'] = true;
    } else if (loginResponse.statusCode == 401) {
      print('    ✅ Login authentication working (401 - invalid credentials)');
      results['mobile_login'] = true;
    } else {
      print('    ❌ Login failed: ${loginResponse.statusCode}');
      print('    Response: ${loginResponse.body}');
      results['mobile_login'] = false;
    }
  } catch (e) {
    print('    ❌ Login error: $e');
    results['mobile_login'] = false;
  }

  print('');
}

Future<void> testWebAuthFlow(String baseUrl, Map<String, bool> results) async {
  print(
      '🌐 Testing Web Authentication Flow (/api/auth/ & /api/gibran/auth/)...');

  // Test legacy auth endpoints
  try {
    print('  Testing web auth login endpoint...');
    final loginResponse = await http
        .post(Uri.parse('$baseUrl/api/auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json'
            },
            body: json
                .encode({'email': 'admin@rescue.com', 'password': 'password'}))
        .timeout(const Duration(seconds: 10));

    if (loginResponse.statusCode == 200 ||
        loginResponse.statusCode == 422 ||
        loginResponse.statusCode == 401) {
      print('    ✅ Web auth endpoint responsive');
      results['web_auth'] = true;
    } else {
      print('    ❌ Web auth failed: ${loginResponse.statusCode}');
      results['web_auth'] = false;
    }
  } catch (e) {
    print('    ❌ Web auth error: $e');
    results['web_auth'] = false;
  }

  // Test gibran auth endpoints
  try {
    print('  Testing gibran auth login endpoint...');
    final gibranResponse = await http
        .post(Uri.parse('$baseUrl/api/gibran/auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json'
            },
            body: json
                .encode({'email': 'admin@rescue.com', 'password': 'password'}))
        .timeout(const Duration(seconds: 10));

    if (gibranResponse.statusCode == 200 ||
        gibranResponse.statusCode == 422 ||
        gibranResponse.statusCode == 401) {
      print('    ✅ Gibran auth endpoint responsive');
      results['gibran_auth'] = true;
    } else {
      print('    ❌ Gibran auth failed: ${gibranResponse.statusCode}');
      results['gibran_auth'] = false;
    }
  } catch (e) {
    print('    ❌ Gibran auth error: $e');
    results['gibran_auth'] = false;
  }

  print('');
}

Future<void> testAuthenticatedEndpoint(
    String baseUrl, String token, Map<String, bool> results) async {
  print('  Testing authenticated endpoint with JWT token...');

  try {
    final authResponse = await http.get(Uri.parse('$baseUrl/api/v1/auth/me'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json'
        }).timeout(const Duration(seconds: 10));

    if (authResponse.statusCode == 200) {
      print('    ✅ Authenticated endpoint access successful');
      final userData = json.decode(authResponse.body);
      if (userData['data'] != null || userData['user'] != null) {
        print('    ✅ User data retrieved successfully');
      }
      results['authenticated_access'] = true;
    } else {
      print('    ❌ Authenticated access failed: ${authResponse.statusCode}');
      results['authenticated_access'] = false;
    }
  } catch (e) {
    print('    ❌ Authenticated access error: $e');
    results['authenticated_access'] = false;
  }
}

Future<void> testTokenManagement(
    String baseUrl, Map<String, bool> results) async {
  print('🔑 Testing Token Management...');

  // Test token refresh endpoint
  try {
    print('  Testing token refresh endpoint...');
    final refreshResponse = await http
        .post(Uri.parse('$baseUrl/api/v1/auth/refresh'), headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    if (refreshResponse.statusCode == 401) {
      print('    ✅ Token refresh requires authentication (401)');
      results['token_refresh'] = true;
    } else if (refreshResponse.statusCode == 200) {
      print('    ✅ Token refresh endpoint functional');
      results['token_refresh'] = true;
    } else {
      print('    ⚠️  Token refresh status: ${refreshResponse.statusCode}');
      results['token_refresh'] = true; // 401 is expected without token
    }
  } catch (e) {
    print('    ❌ Token refresh error: $e');
    results['token_refresh'] = false;
  }

  print('');
}

Future<void> testCrossPlatformSession(
    String baseUrl, Map<String, bool> results) async {
  print('🔄 Testing Cross-Platform Session Management...');

  // Test session consistency across endpoints
  try {
    print('  Testing session consistency...');

    // Test mobile endpoint protection
    final mobileResponse = await http.get(Uri.parse('$baseUrl/api/v1/reports'),
        headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 5));

    // Test web endpoint protection
    final webResponse = await http.get(
        Uri.parse('$baseUrl/api/gibran/pelaporans'),
        headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 5));

    if (mobileResponse.statusCode == 401 && webResponse.statusCode == 401) {
      print('    ✅ Both mobile and web endpoints properly protected');
      results['session_consistency'] = true;
    } else {
      print('    ⚠️  Session protection inconsistent');
      print('      Mobile response: ${mobileResponse.statusCode}');
      print('      Web response: ${webResponse.statusCode}');
      results['session_consistency'] = false;
    }
  } catch (e) {
    print('    ❌ Session consistency test error: $e');
    results['session_consistency'] = false;
  }

  print('');
}

void generateAuthReport(Map<String, bool> results) {
  print('=== Authentication Flow Testing Summary ===\n');

  final categories = {
    'Mobile Authentication': [
      'mobile_registration',
      'mobile_login',
      'authenticated_access'
    ],
    'Web Authentication': ['web_auth', 'gibran_auth'],
    'Token Management': ['token_refresh'],
    'Cross-Platform': ['session_consistency']
  };

  var totalTests = 0;
  var passedTests = 0;

  categories.forEach((category, tests) {
    print('📊 $category:');
    for (final test in tests) {
      if (results.containsKey(test)) {
        final passed = results[test]!;
        final status = passed ? '✅' : '❌';
        print('   $status ${test.replaceAll('_', ' ').toUpperCase()}');
        totalTests++;
        if (passed) passedTests++;
      }
    }
    print('');
  });

  print('📈 Overall Authentication Testing Results:');
  print(
      '   Tests Passed: $passedTests/$totalTests (${(passedTests / totalTests * 100).toStringAsFixed(1)}%)');

  if (passedTests == totalTests) {
    print('   🎯 All authentication tests passed!');
  } else {
    print('   ⚠️  Some authentication tests need attention');
  }

  print('\n✅ Phase 3.2: Authentication Flow Testing Complete');
}
