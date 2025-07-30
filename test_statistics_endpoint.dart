// Test Statistics Endpoint
// Purpose: Directly test the statistics endpoint that's causing the test to hang

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() async {
  print('=== Testing Statistics Endpoint ===');

  // First, get authentication token
  final loginUrl = Uri.parse('http://127.0.0.1:8000/api/auth/login');
  final loginHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json'
  };
  final loginBody =
      jsonEncode({'email': 'test@example.com', 'password': 'password123'});

  try {
    print('Getting authentication token...');
    final loginResponse =
        await http.post(loginUrl, headers: loginHeaders, body: loginBody);
    print('Login status: ${loginResponse.statusCode}');

    if (loginResponse.statusCode == 200) {
      final loginData = jsonDecode(loginResponse.body);
      final token = loginData['data']['tokens']['accessToken'];
      print('Token: ${token.substring(0, 20)}...');

      // Now test the statistics endpoint
      print('\n=== Testing Statistics Endpoint ===');
      final statsUrl =
          Uri.parse('http://127.0.0.1:8000/api/reports/statistics');
      final statsHeaders = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
        'User-Agent': 'Astacala-Rescue-Mobile/1.0.0 (Flutter; Dart)',
      };

      print('Sending request to ${statsUrl}');
      print('Request headers: $statsHeaders');

      // Add timeout to prevent hanging
      final statsResponse = await http
          .get(statsUrl, headers: statsHeaders)
          .timeout(Duration(seconds: 10));

      print('Statistics response status: ${statsResponse.statusCode}');
      print('Statistics response body: ${statsResponse.body}');

      if (statsResponse.statusCode == 200) {
        print('✅ SUCCESS: Statistics endpoint working properly');
      } else {
        print(
            '❌ ERROR: Statistics endpoint returned ${statsResponse.statusCode}');
      }
    } else {
      print('❌ LOGIN FAILED: ${loginResponse.statusCode}');
      print('Response: ${loginResponse.body}');
    }
  } catch (e) {
    print('❌ EXCEPTION during statistics test: $e');
  }
}
