import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('=== Phase 3.1: API Endpoint Validation ===\n');

  final baseUrl = 'http://127.0.0.1:8000';
  final results = <String, Map<String, dynamic>>{};

  // Define all endpoint categories to test
  await testHealthEndpoints(baseUrl, results);
  await testAuthEndpoints(baseUrl, results);
  await testMobileApiEndpoints(baseUrl, results);
  await testWebAdminEndpoints(baseUrl, results);
  await testFileManagementEndpoints(baseUrl, results);
  await testNotificationEndpoints(baseUrl, results);

  // Generate summary report
  generateEndpointReport(results);
}

Future<void> testHealthEndpoints(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('🔍 Testing Health & System Endpoints...');

  final endpoints = ['/api/health'];

  for (final endpoint in endpoints) {
    try {
      final response = await http.get(Uri.parse('$baseUrl$endpoint'), headers: {
        'Accept': 'application/json'
      }).timeout(const Duration(seconds: 5));

      results[endpoint] = {
        'status': response.statusCode,
        'category': 'Health',
        'protected': false,
        'functional': response.statusCode == 200,
        'response_time': DateTime.now().millisecondsSinceEpoch,
      };

      if (response.statusCode == 200) {
        print('  ✅ $endpoint - OK (${response.statusCode})');
        try {
          final data = json.decode(response.body);
          if (data['status'] == 'ok') {
            print('    📊 Health: ${data['message']}');
            print('    🏗️  Version: ${data['version']}');
            print('    🌐 Platform Support: ${data['platform_support']}');
          }
        } catch (e) {
          print('    📊 Health response received');
        }
      } else {
        print('  ❌ $endpoint - Failed (${response.statusCode})');
      }
    } catch (e) {
      print('  ❌ $endpoint - Error: $e');
      results[endpoint] = {
        'status': 0,
        'category': 'Health',
        'protected': false,
        'functional': false,
        'error': e.toString(),
      };
    }
  }
  print('');
}

Future<void> testAuthEndpoints(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('🔐 Testing Authentication Endpoints...');

  final endpoints = [
    '/api/v1/auth/register',
    '/api/v1/auth/login',
    '/api/v1/auth/logout',
    '/api/v1/auth/me',
    '/api/v1/auth/refresh',
    '/api/auth/register',
    '/api/auth/login',
    '/api/auth/logout',
    '/api/auth/me',
    '/api/gibran/auth/login'
  ];

  for (final endpoint in endpoints) {
    await testEndpoint(baseUrl, endpoint, 'Authentication', results);
  }
  print('');
}

Future<void> testMobileApiEndpoints(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('📱 Testing Mobile API Endpoints (/api/v1/)...');

  final endpoints = [
    '/api/v1/reports',
    '/api/v1/reports/statistics',
    '/api/v1/reports/my-reports',
    '/api/v1/reports/pending',
    '/api/v1/users/profile',
    '/api/v1/users/statistics',
    '/api/v1/users/admin-list',
    '/api/v1/forum',
    '/api/v1/notifications',
    '/api/v1/notifications/unread-count',
    '/api/v1/publications',
    '/api/v1/files/storage/statistics'
  ];

  for (final endpoint in endpoints) {
    await testEndpoint(baseUrl, endpoint, 'Mobile API', results);
  }
  print('');
}

Future<void> testWebAdminEndpoints(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('🌐 Testing Web Admin Endpoints (/api/gibran/)...');

  final endpoints = [
    '/api/gibran/pelaporans',
    '/api/gibran/berita-bencana',
    '/api/gibran/dashboard/statistics',
  ];

  for (final endpoint in endpoints) {
    await testEndpoint(baseUrl, endpoint, 'Web Admin', results);
  }
  print('');
}

Future<void> testFileManagementEndpoints(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('📁 Testing File Management Endpoints...');

  final endpoints = [
    '/api/v1/files/avatar',
    '/api/v1/files/storage/statistics'
  ];

  for (final endpoint in endpoints) {
    await testEndpoint(baseUrl, endpoint, 'File Management', results);
  }
  print('');
}

Future<void> testNotificationEndpoints(
    String baseUrl, Map<String, Map<String, dynamic>> results) async {
  print('🔔 Testing Notification Endpoints...');

  final endpoints = [
    '/api/v1/notifications',
    '/api/v1/notifications/unread-count',
    '/api/notifications',
    '/api/gibran/notifikasi/send'
  ];

  for (final endpoint in endpoints) {
    await testEndpoint(baseUrl, endpoint, 'Notifications', results);
  }
  print('');
}

Future<void> testEndpoint(String baseUrl, String endpoint, String category,
    Map<String, Map<String, dynamic>> results) async {
  try {
    final startTime = DateTime.now().millisecondsSinceEpoch;
    final response = await http.get(Uri.parse('$baseUrl$endpoint'),
        headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 5));
    final endTime = DateTime.now().millisecondsSinceEpoch;
    final responseTime = endTime - startTime;

    results[endpoint] = {
      'status': response.statusCode,
      'category': category,
      'protected': response.statusCode == 401,
      'functional': response.statusCode == 200 ||
          response.statusCode == 401 ||
          response.statusCode == 422,
      'response_time': responseTime,
    };

    if (response.statusCode == 401) {
      print('  ✅ $endpoint - Protected (Auth Required) - ${responseTime}ms');
    } else if (response.statusCode == 200) {
      print('  ✅ $endpoint - Accessible - ${responseTime}ms');
    } else if (response.statusCode == 422) {
      print('  ✅ $endpoint - Validation Working - ${responseTime}ms');
    } else if (response.statusCode == 404) {
      print(
          '  ⚠️  $endpoint - Not Found (${response.statusCode}) - ${responseTime}ms');
    } else if (response.statusCode == 500) {
      print(
          '  ❌ $endpoint - Server Error (${response.statusCode}) - ${responseTime}ms');
    } else {
      print(
          '  ⚠️  $endpoint - Status ${response.statusCode} - ${responseTime}ms');
    }
  } catch (e) {
    print('  ❌ $endpoint - Error: $e');
    results[endpoint] = {
      'status': 0,
      'category': category,
      'protected': false,
      'functional': false,
      'error': e.toString(),
    };
  }
}

void generateEndpointReport(Map<String, Map<String, dynamic>> results) {
  print('\n=== API Endpoint Validation Summary ===\n');

  final categories = <String, List<String>>{};
  var totalEndpoints = 0;
  var functionalEndpoints = 0;
  var protectedEndpoints = 0;
  var accessibleEndpoints = 0;
  var errorEndpoints = 0;
  var totalResponseTime = 0;
  var responseTimeCount = 0;

  // Categorize results
  results.forEach((endpoint, data) {
    final category = data['category'] as String;
    if (!categories.containsKey(category)) {
      categories[category] = [];
    }
    categories[category]!.add(endpoint);

    totalEndpoints++;
    if (data['functional'] == true) functionalEndpoints++;
    if (data['protected'] == true) protectedEndpoints++;
    if (data['status'] == 200) accessibleEndpoints++;
    if (data['status'] == 0 || data['status'] >= 500) errorEndpoints++;

    if (data['response_time'] != null) {
      totalResponseTime += data['response_time'] as int;
      responseTimeCount++;
    }
  });

  // Print summary by category
  categories.forEach((category, endpoints) {
    print('📊 $category: ${endpoints.length} endpoints');
    for (final endpoint in endpoints) {
      final data = results[endpoint]!;
      final status = data['status'];
      final functional = data['functional'] == true ? '✅' : '❌';
      final responseTime =
          data['response_time'] != null ? '${data['response_time']}ms' : 'N/A';
      print('   $functional $endpoint - Status: $status - Time: $responseTime');
    }
    print('');
  });

  // Overall statistics
  print('📈 Overall Statistics:');
  print('   Total Endpoints Tested: $totalEndpoints');
  print(
      '   Functional Endpoints: $functionalEndpoints/$totalEndpoints (${(functionalEndpoints / totalEndpoints * 100).toStringAsFixed(1)}%)');
  print(
      '   Protected Endpoints: $protectedEndpoints/$totalEndpoints (${(protectedEndpoints / totalEndpoints * 100).toStringAsFixed(1)}%)');
  print(
      '   Accessible Endpoints: $accessibleEndpoints/$totalEndpoints (${(accessibleEndpoints / totalEndpoints * 100).toStringAsFixed(1)}%)');
  print(
      '   Error Endpoints: $errorEndpoints/$totalEndpoints (${(errorEndpoints / totalEndpoints * 100).toStringAsFixed(1)}%)');

  if (responseTimeCount > 0) {
    final avgResponseTime = totalResponseTime / responseTimeCount;
    print('   Average Response Time: ${avgResponseTime.toStringAsFixed(1)}ms');
  }

  print('\n✅ Phase 3.1: API Endpoint Validation Complete');
}
