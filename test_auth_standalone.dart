// Standalone Authentication Test
// Purpose: Verify raw HTTP authentication works without Flutter bindings
// Created: July 24, 2025

import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> main() async {
  print('=== Standalone Authentication Test ===');

  try {
    // Test raw HTTP login (bypassing ApiService.login)
    final url = Uri.parse('http://127.0.0.1:8000/api/auth/login');
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'User-Agent': 'Astacala-Rescue-Mobile/1.0.0 (Flutter; Dart)',
    };

    final body = jsonEncode({
      'email': 'test@example.com',
      'password': 'password123',
    });

    print('Sending login request to $url');
    print('Request headers: $headers');
    print('Request body: $body');

    final response = await http.post(url, headers: headers, body: body);

    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;

      // Extract token directly from the login response
      if (data['success'] == true &&
          data['data'] != null &&
          data['data']['tokens'] != null &&
          data['data']['tokens']['accessToken'] != null) {
        final token = data['data']['tokens']['accessToken'] as String;
        print('✅ SUCCESS: Token extracted: $token');

        // Test protected endpoint with the token
        await testProtectedEndpoint(token);
      } else {
        print(
            '❌ FAILED: Login response did not contain valid token: ${data.toString()}');
      }
    } else {
      print(
          '❌ FAILED: Login failed with status ${response.statusCode}: ${response.body}');
    }
  } catch (e) {
    print('❌ ERROR: $e');
  }
}

Future<void> testProtectedEndpoint(String token) async {
  print('\n=== Testing Protected Endpoint ===');

  try {
    final url = Uri.parse('http://127.0.0.1:8000/api/users/profile');
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      'User-Agent': 'Astacala-Rescue-Mobile/1.0.0 (Flutter; Dart)',
    };

    print('Sending request to $url');
    print('Request headers: $headers');

    final response = await http.get(url, headers: headers);

    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      print('✅ SUCCESS: Protected endpoint access successful');
    } else {
      print('❌ FAILED: Protected endpoint returned ${response.statusCode}');
    }
  } catch (e) {
    print('❌ ERROR: $e');
  }
}
