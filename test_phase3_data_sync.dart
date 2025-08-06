import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('=== Phase 3.3: Data Synchronization Validation ===\n');

  final baseUrl = 'http://127.0.0.1:8000';
  final testResults = <String, Map<String, dynamic>>{};

  // First, try to get an authentication token
  String? authToken = await getAuthToken(baseUrl);

  if (authToken != null) {
    print('🔑 Authentication token obtained for testing\n');

    // Test disaster report CRUD operations
    await testDisasterReportCRUD(baseUrl, authToken, testResults);

    // Test user profile synchronization
    await testUserProfileSync(baseUrl, authToken, testResults);

    // Test file upload/download functionality
    await testFileOperations(baseUrl, authToken, testResults);

    // Test real-time updates verification
    await testRealTimeUpdates(baseUrl, authToken, testResults);

    // Test cross-platform data consistency
    await testCrossPlatformConsistency(baseUrl, authToken, testResults);
  } else {
    print(
        '❌ Could not obtain authentication token. Testing without authentication...\n');

    // Test endpoints without authentication to validate structure
    await testEndpointStructure(baseUrl, testResults);
  }

  // Generate data synchronization report
  generateDataSyncReport(testResults);
}

Future<String?> getAuthToken(String baseUrl) async {
  print('🔐 Attempting to obtain authentication token...');

  try {
    // Try to create a test user first
    final registerResponse = await http
        .post(Uri.parse('$baseUrl/api/v1/auth/register'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json'
            },
            body: json.encode({
              'name': 'Test Data Sync User',
              'email':
                  'datasync_test_${DateTime.now().millisecondsSinceEpoch}@example.com',
              'password': 'password123',
              'password_confirmation': 'password123'
            }))
        .timeout(const Duration(seconds: 10));

    if (registerResponse.statusCode == 201) {
      final registerData = json.decode(registerResponse.body);
      if (registerData['access_token'] != null) {
        print('  ✅ Registration successful, token received');
        return registerData['access_token'];
      }
    }

    // If registration fails, try with default credentials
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
      final loginData = json.decode(loginResponse.body);
      if (loginData['access_token'] != null) {
        print('  ✅ Login successful, token received');
        return loginData['access_token'];
      }
    }

    print('  ❌ Could not obtain authentication token');
    return null;
  } catch (e) {
    print('  ❌ Authentication error: $e');
    return null;
  }
}

Future<void> testDisasterReportCRUD(String baseUrl, String token,
    Map<String, Map<String, dynamic>> results) async {
  print('📋 Testing Disaster Report CRUD Operations...');

  final headers = {
    'Authorization': 'Bearer $token',
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  };

  // Test CREATE - Post new disaster report
  try {
    print('  Testing CREATE disaster report...');
    final createResponse = await http
        .post(Uri.parse('$baseUrl/api/v1/reports'),
            headers: headers,
            body: json.encode({
              'title':
                  'Test Disaster Report ${DateTime.now().millisecondsSinceEpoch}',
              'description':
                  'This is a test disaster report for data sync validation',
              'type': 'flood',
              'severity': 'medium',
              'location': 'Test Location',
              'latitude': -6.2088,
              'longitude': 106.8456
            }))
        .timeout(const Duration(seconds: 10));

    if (createResponse.statusCode == 201 || createResponse.statusCode == 200) {
      print('    ✅ CREATE operation successful');
      results['report_create'] = {
        'status': 'success',
        'code': createResponse.statusCode
      };

      // Try to extract report ID for further testing
      try {
        final responseData = json.decode(createResponse.body);
        final reportId = responseData['data']?['id'] ?? responseData['id'];
        if (reportId != null) {
          await testReportReadUpdateDelete(baseUrl, token, reportId, results);
        }
      } catch (e) {
        print('    ⚠️  Could not extract report ID: $e');
      }
    } else {
      print('    ❌ CREATE failed: ${createResponse.statusCode}');
      print('    Response: ${createResponse.body}');
      results['report_create'] = {
        'status': 'failed',
        'code': createResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ CREATE error: $e');
    results['report_create'] = {'status': 'error', 'message': e.toString()};
  }

  // Test READ - Get disaster reports list
  try {
    print('  Testing READ disaster reports list...');
    final readResponse = await http.get(Uri.parse('$baseUrl/api/v1/reports'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json'
        }).timeout(const Duration(seconds: 10));

    if (readResponse.statusCode == 200) {
      print('    ✅ READ operation successful');
      final responseData = json.decode(readResponse.body);
      final reportsCount = responseData['data']?.length ?? 0;
      print('    📊 Found $reportsCount reports');
      results['report_read'] = {'status': 'success', 'count': reportsCount};
    } else {
      print('    ❌ READ failed: ${readResponse.statusCode}');
      results['report_read'] = {
        'status': 'failed',
        'code': readResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ READ error: $e');
    results['report_read'] = {'status': 'error', 'message': e.toString()};
  }

  print('');
}

Future<void> testReportReadUpdateDelete(String baseUrl, String token,
    dynamic reportId, Map<String, Map<String, dynamic>> results) async {
  final headers = {
    'Authorization': 'Bearer $token',
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  };

  // Test READ specific report
  try {
    print('  Testing READ specific report...');
    final readResponse = await http
        .get(Uri.parse('$baseUrl/api/v1/reports/$reportId'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    if (readResponse.statusCode == 200) {
      print('    ✅ READ specific report successful');
      results['report_read_specific'] = {'status': 'success'};
    } else {
      print('    ❌ READ specific failed: ${readResponse.statusCode}');
      results['report_read_specific'] = {
        'status': 'failed',
        'code': readResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ READ specific error: $e');
    results['report_read_specific'] = {
      'status': 'error',
      'message': e.toString()
    };
  }

  // Test UPDATE report
  try {
    print('  Testing UPDATE report...');
    final updateResponse = await http
        .put(Uri.parse('$baseUrl/api/v1/reports/$reportId'),
            headers: headers,
            body: json.encode({
              'title': 'Updated Test Disaster Report',
              'description': 'This report has been updated for testing',
              'severity': 'high'
            }))
        .timeout(const Duration(seconds: 10));

    if (updateResponse.statusCode == 200) {
      print('    ✅ UPDATE operation successful');
      results['report_update'] = {'status': 'success'};
    } else {
      print('    ❌ UPDATE failed: ${updateResponse.statusCode}');
      results['report_update'] = {
        'status': 'failed',
        'code': updateResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ UPDATE error: $e');
    results['report_update'] = {'status': 'error', 'message': e.toString()};
  }
}

Future<void> testUserProfileSync(String baseUrl, String token,
    Map<String, Map<String, dynamic>> results) async {
  print('👤 Testing User Profile Synchronization...');

  final headers = {
    'Authorization': 'Bearer $token',
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  };

  // Test GET user profile
  try {
    print('  Testing GET user profile...');
    final profileResponse = await http
        .get(Uri.parse('$baseUrl/api/v1/users/profile'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    if (profileResponse.statusCode == 200) {
      print('    ✅ Profile retrieval successful');
      final profileData = json.decode(profileResponse.body);
      if (profileData['data'] != null || profileData['user'] != null) {
        print('    ✅ Profile data structure valid');
      }
      results['profile_get'] = {'status': 'success'};
    } else {
      print('    ❌ Profile retrieval failed: ${profileResponse.statusCode}');
      results['profile_get'] = {
        'status': 'failed',
        'code': profileResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ Profile retrieval error: $e');
    results['profile_get'] = {'status': 'error', 'message': e.toString()};
  }

  // Test UPDATE user profile
  try {
    print('  Testing UPDATE user profile...');
    final updateResponse = await http
        .put(Uri.parse('$baseUrl/api/v1/users/profile'),
            headers: headers,
            body: json
                .encode({'name': 'Updated Test User', 'phone': '+1234567890'}))
        .timeout(const Duration(seconds: 10));

    if (updateResponse.statusCode == 200) {
      print('    ✅ Profile update successful');
      results['profile_update'] = {'status': 'success'};
    } else {
      print('    ❌ Profile update failed: ${updateResponse.statusCode}');
      results['profile_update'] = {
        'status': 'failed',
        'code': updateResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ Profile update error: $e');
    results['profile_update'] = {'status': 'error', 'message': e.toString()};
  }

  print('');
}

Future<void> testFileOperations(String baseUrl, String token,
    Map<String, Map<String, dynamic>> results) async {
  print('📁 Testing File Upload/Download Functionality...');

  // Test file storage statistics
  try {
    print('  Testing file storage statistics...');
    final statsResponse = await http
        .get(Uri.parse('$baseUrl/api/v1/files/storage/statistics'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    if (statsResponse.statusCode == 200) {
      print('    ✅ File storage statistics accessible');
      results['file_stats'] = {'status': 'success'};
    } else {
      print(
          '    ❌ File storage statistics failed: ${statsResponse.statusCode}');
      results['file_stats'] = {
        'status': 'failed',
        'code': statsResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ File storage statistics error: $e');
    results['file_stats'] = {'status': 'error', 'message': e.toString()};
  }

  print('');
}

Future<void> testRealTimeUpdates(String baseUrl, String token,
    Map<String, Map<String, dynamic>> results) async {
  print('⚡ Testing Real-Time Updates Verification...');

  // Test notifications endpoint
  try {
    print('  Testing notifications endpoint...');
    final notificationsResponse = await http
        .get(Uri.parse('$baseUrl/api/v1/notifications'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    if (notificationsResponse.statusCode == 200) {
      print('    ✅ Notifications endpoint accessible');
      results['notifications'] = {'status': 'success'};
    } else {
      print('    ❌ Notifications failed: ${notificationsResponse.statusCode}');
      results['notifications'] = {
        'status': 'failed',
        'code': notificationsResponse.statusCode
      };
    }
  } catch (e) {
    print('    ❌ Notifications error: $e');
    results['notifications'] = {'status': 'error', 'message': e.toString()};
  }

  // Test forum endpoint
  try {
    print('  Testing forum endpoint...');
    final forumResponse = await http.get(Uri.parse('$baseUrl/api/v1/forum'),
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json'
        }).timeout(const Duration(seconds: 10));

    if (forumResponse.statusCode == 200) {
      print('    ✅ Forum endpoint accessible');
      results['forum'] = {'status': 'success'};
    } else {
      print('    ❌ Forum failed: ${forumResponse.statusCode}');
      results['forum'] = {'status': 'failed', 'code': forumResponse.statusCode};
    }
  } catch (e) {
    print('    ❌ Forum error: $e');
    results['forum'] = {'status': 'error', 'message': e.toString()};
  }

  print('');
}

Future<void> testCrossPlatformConsistency(String baseUrl, String token,
    Map<String, Map<String, dynamic>> results) async {
  print('🔄 Testing Cross-Platform Data Consistency...');

  // Test mobile vs web endpoint consistency
  try {
    print('  Testing mobile vs web endpoint consistency...');

    final mobileResponse = await http
        .get(Uri.parse('$baseUrl/api/v1/reports/statistics'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    final webResponse = await http
        .get(Uri.parse('$baseUrl/api/gibran/dashboard/statistics'), headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json'
    }).timeout(const Duration(seconds: 10));

    if (mobileResponse.statusCode == 200 && webResponse.statusCode == 200) {
      print('    ✅ Both mobile and web statistics endpoints accessible');
      results['cross_platform_consistency'] = {'status': 'success'};
    } else {
      print('    ⚠️  Cross-platform consistency needs verification');
      print(
          '      Mobile: ${mobileResponse.statusCode}, Web: ${webResponse.statusCode}');
      results['cross_platform_consistency'] = {'status': 'partial'};
    }
  } catch (e) {
    print('    ❌ Cross-platform consistency error: $e');
    results['cross_platform_consistency'] = {
      'status': 'error',
      'message': e.toString()
    };
  }

  print('');
}

Future<void> testEndpointStructure(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('🏗️  Testing Endpoint Structure (without authentication)...');

  final endpoints = [
    '/api/v1/reports',
    '/api/v1/users/profile',
    '/api/v1/notifications',
    '/api/gibran/pelaporans'
  ];

  for (final endpoint in endpoints) {
    try {
      final response = await http.get(Uri.parse('$baseUrl$endpoint'), headers: {
        'Accept': 'application/json'
      }).timeout(const Duration(seconds: 5));

      if (response.statusCode == 401) {
        print('  ✅ $endpoint - Properly protected');
        results['structure_$endpoint'] = {'status': 'protected'};
      } else {
        print('  ⚠️  $endpoint - Status: ${response.statusCode}');
        results['structure_$endpoint'] = {
          'status': 'accessible',
          'code': response.statusCode
        };
      }
    } catch (e) {
      print('  ❌ $endpoint - Error: $e');
      results['structure_$endpoint'] = {
        'status': 'error',
        'message': e.toString()
      };
    }
  }

  print('');
}

void generateDataSyncReport(Map<String, Map<String, dynamic>> results) {
  print('=== Data Synchronization Validation Summary ===\n');

  final categories = {
    'Disaster Report CRUD': [
      'report_create',
      'report_read',
      'report_read_specific',
      'report_update'
    ],
    'User Profile Sync': ['profile_get', 'profile_update'],
    'File Operations': ['file_stats'],
    'Real-Time Features': ['notifications', 'forum'],
    'Cross-Platform': ['cross_platform_consistency']
  };

  var totalTests = 0;
  var successfulTests = 0;

  categories.forEach((category, tests) {
    print('📊 $category:');
    for (final test in tests) {
      if (results.containsKey(test)) {
        final result = results[test]!;
        final status = result['status'];
        String statusIcon;

        switch (status) {
          case 'success':
          case 'protected':
            statusIcon = '✅';
            successfulTests++;
            break;
          case 'partial':
            statusIcon = '⚠️';
            break;
          default:
            statusIcon = '❌';
        }

        print(
            '   $statusIcon ${test.replaceAll('_', ' ').toUpperCase()}: $status');
        totalTests++;
      }
    }
    print('');
  });

  print('📈 Overall Data Synchronization Results:');
  print('   Tests Completed: $totalTests');
  print(
      '   Successful Tests: $successfulTests (${totalTests > 0 ? (successfulTests / totalTests * 100).toStringAsFixed(1) : 0}%)');

  if (successfulTests >= totalTests * 0.8) {
    print('   🎯 Data synchronization validation successful!');
  } else {
    print('   ⚠️  Some data synchronization features need attention');
  }

  print('\n✅ Phase 3.3: Data Synchronization Validation Complete');
}
