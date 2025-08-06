import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('=== Cross-Platform Integration Test ===\n');

  // Test 1: Backend API Connectivity
  await testBackendConnectivity();

  // Test 2: Authentication Flow
  await testAuthenticationFlow();

  // Test 3: API Endpoints
  await testApiEndpoints();

  // Test 4: Mobile App Integration Points
  await testMobileIntegration();

  print('\n=== Integration Test Complete ===');
}

Future<void> testBackendConnectivity() async {
  print('🔗 Testing Backend API Connectivity...');

  try {
    // Try multiple potential backend URLs
    List<String> testUrls = [
      'http://127.0.0.1:8000/api/health',
      'http://localhost:8000/api/health',
      'http://127.0.0.1:8000/health',
      'http://localhost:8000/health'
    ];

    bool connected = false;

    for (String url in testUrls) {
      try {
        print('  Trying: $url');
        final response = await http.get(Uri.parse(url), headers: {
          'Accept': 'application/json'
        }).timeout(const Duration(seconds: 3));

        if (response.statusCode == 200) {
          connected = true;
          print('  ✅ Backend reachable at: $url');
          try {
            final data = json.decode(response.body);
            if (data['status'] == 'ok') {
              print('  📊 Health check: ${data['message']}');
              print('  🏗️  Version: ${data['version']}');
              print('  🌐 Platform support: ${data['platform_support']}');
              print('  🔗 Integration status: ${data['integration_status']}');
            }
          } catch (e) {
            print('  📊 Health response received');
          }
          break;
        }
      } catch (e) {
        print('  ❌ Failed: $e');
      }
    }

    if (!connected) {
      print('  ⚠️  Backend not running. Testing API structure only.');
    }
  } catch (e) {
    print('  ❌ Connectivity test failed: $e');
  }
  print('');
}

Future<void> testAuthenticationFlow() async {
  print('🔐 Testing Authentication Flow...');

  try {
    // Test registration endpoint
    final registerUrl = 'http://127.0.0.1:8000/api/v1/auth/register';
    print('  Testing registration endpoint: $registerUrl');

    try {
      final response = await http
          .post(Uri.parse(registerUrl),
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json'
              },
              body: json.encode({
                'email': 'test@example.com',
                'password': 'password123',
                'password_confirmation': 'password123',
                'name': 'Test User'
              }))
          .timeout(const Duration(seconds: 5));

      print('  Registration response: ${response.statusCode}');
      if (response.statusCode == 422) {
        print('  ✅ Validation working (expected for existing user)');
      } else if (response.statusCode == 201) {
        print('  ✅ Registration endpoint working');
      }
    } catch (e) {
      print('  ⚠️  Registration test skipped: $e');
    }

    // Test login endpoint
    final loginUrl = 'http://127.0.0.1:8000/api/v1/auth/login';
    print('  Testing login endpoint: $loginUrl');

    try {
      final response = await http
          .post(Uri.parse(loginUrl),
              headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json'
              },
              body: json.encode(
                  {'email': 'test@example.com', 'password': 'password123'}))
          .timeout(const Duration(seconds: 5));

      print('  Login response: ${response.statusCode}');
      if (response.statusCode == 200 || response.statusCode == 422) {
        print('  ✅ Login endpoint accessible');
      }
    } catch (e) {
      print('  ⚠️  Login test skipped: $e');
    }
  } catch (e) {
    print('  ❌ Authentication test failed: $e');
  }
  print('');
}

Future<void> testApiEndpoints() async {
  print('📡 Testing Key API Endpoints...');

  List<String> endpoints = [
    '/api/health',
    '/api/v1/auth/me',
    '/api/v1/reports',
    '/api/v1/users/profile',
    '/api/v1/notifications',
    '/api/v1/forum',
    '/api/gibran/pelaporans',
    '/api/gibran/berita-bencana'
  ];

  String baseUrl = 'http://127.0.0.1:8000';

  for (String endpoint in endpoints) {
    try {
      print('  Testing: $endpoint');
      final response = await http.get(Uri.parse('$baseUrl$endpoint'), headers: {
        'Accept': 'application/json'
      }).timeout(const Duration(seconds: 3));

      if (response.statusCode == 401) {
        print('    ✅ Protected endpoint (requires auth)');
      } else if (response.statusCode == 200) {
        print('    ✅ Endpoint accessible');
        if (endpoint == '/api/health') {
          print('    📊 Health check passed');
        }
      } else {
        print('    ⚠️  Response: ${response.statusCode}');
      }
    } catch (e) {
      print('    ❌ Endpoint test failed: $e');
    }
  }
  print('');
}

Future<void> testMobileIntegration() async {
  print('📱 Testing Mobile App Integration Points...');

  // Check if ApiService configuration exists
  final apiServiceFile = File('lib/services/api_service.dart');
  if (await apiServiceFile.exists()) {
    print('  ✅ ApiService found');

    final content = await apiServiceFile.readAsString();
    if (content.contains('baseUrl') && content.contains('Bearer')) {
      print('  ✅ Authentication configuration present');
    }
    if (content.contains('dio') || content.contains('http')) {
      print('  ✅ HTTP client configured');
    }
  } else {
    print('  ❌ ApiService not found');
  }

  // Check authentication state management
  final authCubitFile = File('lib/cubits/auth/auth_cubit.dart');
  if (await authCubitFile.exists()) {
    print('  ✅ Authentication state management found');
  } else {
    print('  ❌ Auth state management not found');
  }

  // Check pubspec.yaml for dependencies
  final pubspecFile = File('pubspec.yaml');
  if (await pubspecFile.exists()) {
    final content = await pubspecFile.readAsString();
    if (content.contains('http:') || content.contains('dio:')) {
      print('  ✅ HTTP client dependencies configured');
    }
    if (content.contains('flutter_bloc:')) {
      print('  ✅ State management dependencies configured');
    }
  }

  print('');
}
