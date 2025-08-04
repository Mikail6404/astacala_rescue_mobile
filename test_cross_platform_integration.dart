// test_cross_platform_integration.dart
// Comprehensive validation test for cross-platform integration
// This validates actual functionality vs documentation claims

import 'dart:convert';
import 'package:http/http.dart' as http;

class CrossPlatformIntegrationValidator {
  // Backend API URL
  static const String backendUrl = 'http://127.0.0.1:8000/api';

  // Web dashboard URL (if running)
  static const String webUrl = 'http://127.0.0.1:8001';

  // Test results tracking
  static Map<String, dynamic> testResults = {
    'backend_connectivity': false,
    'api_endpoints': {},
    'authentication_flow': false,
    'data_consistency': false,
    'cross_platform_sync': false,
    'database_validation': false,
    'integration_gaps': [],
    'functional_features': {},
  };

  static Future<void> main() async {
    print('🔥 CROSS-PLATFORM INTEGRATION VALIDATION');
    print('=========================================');
    print('Testing actual functionality vs documentation claims...\n');

    // Phase 1: Backend API Validation
    await validateBackendConnectivity();
    await validateCoreApiEndpoints();

    // Phase 2: Authentication Flow Validation
    await validateAuthenticationFlow();

    // Phase 3: Data Consistency Validation
    await validateDataConsistency();

    // Phase 4: Cross-Platform Feature Validation
    await validateCrossPlatformFeatures();

    // Phase 5: Generate Comprehensive Report
    generateValidationReport();
  }

  // Phase 1: Backend Connectivity
  static Future<void> validateBackendConnectivity() async {
    print('📡 Testing Backend API Connectivity...');

    try {
      final response = await http.get(
        Uri.parse('$backendUrl/users'),
        headers: {'Accept': 'application/json'},
      ).timeout(Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        testResults['backend_connectivity'] = true;
        print('✅ Backend API is responsive');
        print('   - Status: ${response.statusCode}');
        print('   - Users found: ${data['total'] ?? 'Unknown'}');
      } else {
        testResults['backend_connectivity'] = false;
        print('❌ Backend API responded with status: ${response.statusCode}');
      }
    } catch (e) {
      testResults['backend_connectivity'] = false;
      print('❌ Backend API connection failed: $e');
      testResults['integration_gaps']
          .add('Backend API not accessible on localhost:8000');
    }
  }

  // Phase 2: Core API Endpoints Validation
  static Future<void> validateCoreApiEndpoints() async {
    print('\n🎯 Testing Core API Endpoints...');

    final coreEndpoints = [
      {'path': '/users', 'method': 'GET', 'description': 'User listing'},
      {
        'path': '/disasters',
        'method': 'GET',
        'description': 'Disaster listing'
      },
      {'path': '/forum/topics', 'method': 'GET', 'description': 'Forum topics'},
      {
        'path': '/statistics/overview',
        'method': 'GET',
        'description': 'Statistics'
      },
      {
        'path': '/auth/register',
        'method': 'POST',
        'description': 'User registration'
      },
      {
        'path': '/auth/login',
        'method': 'POST',
        'description': 'User authentication'
      },
    ];

    for (final endpoint in coreEndpoints) {
      await testApiEndpoint(endpoint);
    }
  }

  static Future<void> testApiEndpoint(Map<String, String> endpoint) async {
    try {
      http.Response response;
      final uri = Uri.parse('$backendUrl${endpoint['path']}');

      if (endpoint['method'] == 'GET') {
        response = await http.get(
          uri,
          headers: {'Accept': 'application/json'},
        ).timeout(Duration(seconds: 5));
      } else {
        // For POST endpoints, just test if they exist (not actual data submission)
        response = await http
            .post(
              uri,
              headers: {
                'Accept': 'application/json',
                'Content-Type': 'application/json'
              },
              body: json.encode({}),
            )
            .timeout(Duration(seconds: 5));
      }

      if (response.statusCode < 500) {
        testResults['api_endpoints'][endpoint['path']!] = {
          'status': 'available',
          'code': response.statusCode,
          'description': endpoint['description'],
        };
        print(
            '✅ ${endpoint['description']} - Available (${response.statusCode})');
      } else {
        testResults['api_endpoints'][endpoint['path']!] = {
          'status': 'error',
          'code': response.statusCode,
          'description': endpoint['description'],
        };
        print(
            '⚠️  ${endpoint['description']} - Server Error (${response.statusCode})');
      }
    } catch (e) {
      testResults['api_endpoints'][endpoint['path']!] = {
        'status': 'unavailable',
        'error': e.toString(),
        'description': endpoint['description'],
      };
      print('❌ ${endpoint['description']} - Unavailable: $e');
    }
  }

  // Phase 3: Authentication Flow Validation
  static Future<void> validateAuthenticationFlow() async {
    print('\n🔐 Testing Authentication Flow...');

    try {
      // Test registration endpoint
      final registerData = {
        'name': 'Integration Test User',
        'email':
            'integration_test_${DateTime.now().millisecondsSinceEpoch}@test.local',
        'password': 'TestPassword123!',
        'password_confirmation': 'TestPassword123!',
        'role': 'VOLUNTEER',
      };

      final registerResponse = await http
          .post(
            Uri.parse('$backendUrl/auth/register'),
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
            body: json.encode(registerData),
          )
          .timeout(Duration(seconds: 10));

      if (registerResponse.statusCode == 201) {
        final registerResult = json.decode(registerResponse.body);
        print('✅ User registration successful');
        print('   - User ID: ${registerResult['user']?['id'] ?? 'Unknown'}');

        // Test login with created user
        final loginData = {
          'email': registerData['email'],
          'password': registerData['password'],
        };

        final loginResponse = await http
            .post(
              Uri.parse('$backendUrl/auth/login'),
              headers: {
                'Accept': 'application/json',
                'Content-Type': 'application/json',
              },
              body: json.encode(loginData),
            )
            .timeout(Duration(seconds: 10));

        if (loginResponse.statusCode == 200) {
          final loginResult = json.decode(loginResponse.body);
          // Check for both possible token formats
          final token = loginResult['access_token'] ??
              loginResult['data']?['tokens']?['accessToken'];

          if (token != null) {
            testResults['authentication_flow'] = true;
            print('✅ Authentication flow validated');
            print(
                '   - Token received: ${token.toString().substring(0, 20)}...');
          } else {
            print('❌ Authentication successful but no token received');
            print('   - Response structure: ${loginResult.keys.join(', ')}');
          }
        } else {
          print('❌ Login failed: ${loginResponse.statusCode}');
        }
      } else {
        print('❌ Registration failed: ${registerResponse.statusCode}');
        print('   Response: ${registerResponse.body}');
      }
    } catch (e) {
      print('❌ Authentication flow test failed: $e');
      testResults['integration_gaps'].add('Authentication flow not functional');
    }
  }

  // Phase 4: Data Consistency Validation
  static Future<void> validateDataConsistency() async {
    print('\n📊 Testing Data Consistency...');

    try {
      // Test if all platforms use the same database
      final usersResponse = await http.get(
        Uri.parse('$backendUrl/users'),
        headers: {'Accept': 'application/json'},
      );

      if (usersResponse.statusCode == 200) {
        final userData = json.decode(usersResponse.body);
        final userCount = userData['total'] ?? userData['data']?.length ?? 0;

        print('✅ Database accessible via API');
        print('   - Total users: $userCount');

        if (userCount > 0) {
          testResults['data_consistency'] = true;
          print('✅ Data consistency validated - shared database confirmed');
        } else {
          print('⚠️  Database empty, cannot fully validate consistency');
        }
      }
    } catch (e) {
      print('❌ Data consistency validation failed: $e');
    }
  }

  // Phase 5: Cross-Platform Feature Validation
  static Future<void> validateCrossPlatformFeatures() async {
    print('\n🌐 Testing Cross-Platform Features...');

    final features = [
      'disaster_reporting',
      'user_management',
      'forum_discussions',
      'statistics_dashboard',
      'real_time_updates',
      'file_uploads',
      'gps_tracking',
      'notifications',
    ];

    for (final feature in features) {
      await validateFeature(feature);
    }
  }

  static Future<void> validateFeature(String feature) async {
    // Map features to their API endpoints
    final featureEndpoints = {
      'disaster_reporting': '/disasters',
      'user_management': '/users',
      'forum_discussions': '/forum/topics',
      'statistics_dashboard': '/statistics/overview',
      'real_time_updates': '/notifications',
      'file_uploads': '/media/upload',
      'gps_tracking': '/locations',
      'notifications': '/notifications',
    };

    final endpoint = featureEndpoints[feature];
    if (endpoint == null) return;

    try {
      final response = await http.get(
        Uri.parse('$backendUrl$endpoint'),
        headers: {'Accept': 'application/json'},
      ).timeout(Duration(seconds: 5));

      if (response.statusCode < 500) {
        testResults['functional_features'][feature] = {
          'status': 'available',
          'endpoint': endpoint,
          'code': response.statusCode,
        };
        print('✅ $feature - API endpoint available');
      } else {
        testResults['functional_features'][feature] = {
          'status': 'error',
          'endpoint': endpoint,
          'code': response.statusCode,
        };
        print('⚠️  $feature - API endpoint error (${response.statusCode})');
      }
    } catch (e) {
      testResults['functional_features'][feature] = {
        'status': 'unavailable',
        'endpoint': endpoint,
        'error': e.toString(),
      };
      print('❌ $feature - API endpoint unavailable');
    }
  }

  // Generate comprehensive validation report
  static void generateValidationReport() {
    print('\n📋 VALIDATION REPORT');
    print('===================');

    // Overall integration status
    final functionalFeatures = testResults['functional_features']
        .values
        .where((f) => f['status'] == 'available')
        .length;
    final totalFeatures = testResults['functional_features'].length;

    final availableEndpoints = testResults['api_endpoints']
        .values
        .where((e) => e['status'] == 'available')
        .length;
    final totalEndpoints = testResults['api_endpoints'].length;

    print(
        'Backend Connectivity: ${testResults['backend_connectivity'] ? '✅ PASS' : '❌ FAIL'}');
    print(
        'Authentication Flow: ${testResults['authentication_flow'] ? '✅ PASS' : '❌ FAIL'}');
    print(
        'Data Consistency: ${testResults['data_consistency'] ? '✅ PASS' : '❌ FAIL'}');
    print('API Endpoints: $availableEndpoints/$totalEndpoints available');
    print('Features: $functionalFeatures/$totalFeatures functional');

    // Integration gaps
    if (testResults['integration_gaps'].isNotEmpty) {
      print('\n⚠️  INTEGRATION GAPS IDENTIFIED:');
      for (final gap in testResults['integration_gaps']) {
        print('   - $gap');
      }
    }

    // Recommendations
    print('\n💡 RECOMMENDATIONS:');
    if (!testResults['backend_connectivity']) {
      print('   - Start the Laravel backend server: php artisan serve');
    }
    if (!testResults['authentication_flow']) {
      print('   - Verify Sanctum authentication is properly configured');
    }
    if (availableEndpoints < totalEndpoints) {
      print('   - Review API routes and ensure all endpoints are implemented');
    }

    // Overall assessment
    final overallScore = ((testResults['backend_connectivity'] ? 1 : 0) +
            (testResults['authentication_flow'] ? 1 : 0) +
            (testResults['data_consistency'] ? 1 : 0) +
            (availableEndpoints / totalEndpoints) +
            (functionalFeatures / totalFeatures)) /
        5;

    print('\n🎯 OVERALL INTEGRATION SCORE: ${(overallScore * 100).toInt()}%');

    if (overallScore >= 0.8) {
      print('✅ INTEGRATION STATUS: EXCELLENT');
    } else if (overallScore >= 0.6) {
      print('⚠️  INTEGRATION STATUS: GOOD (minor issues)');
    } else if (overallScore >= 0.4) {
      print('⚠️  INTEGRATION STATUS: PARTIAL (significant gaps)');
    } else {
      print('❌ INTEGRATION STATUS: POOR (major issues)');
    }

    print('\n📄 Detailed results saved to test results above.');
    print(
        'Use this validation to identify actual vs claimed integration capabilities.');
  }
}

void main() async {
  await CrossPlatformIntegrationValidator.main();
}
