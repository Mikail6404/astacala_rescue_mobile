import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

// Simple test to store authentication token for debugging
Future<void> main() async {
  if (kIsWeb) {
    print('Web platform detected - using localStorage simulation');
    // For web, we can't directly use SharedPreferences from a script
    // The user will need to login through the app interface
    print('Please login through the web app interface with:');
    print('Email: testuser@example.com');
    print('Password: password123');
    return;
  }

  print('=== Authentication Token Injection Test ===');

  try {
    // Login to get a fresh token
    final response = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/auth/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: json.encode({
        'email': 'testuser@example.com',
        'password': 'password123',
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final token = data['data']['tokens']['accessToken'];

      print('Login successful! Token: ${token.substring(0, 20)}...');

      // Store the token in SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);

      print('✓ Token stored in SharedPreferences');

      // Verify it was stored
      final storedToken = prefs.getString('auth_token');
      if (storedToken == token) {
        print('✓ Token verification successful');
      } else {
        print('✗ Token verification failed');
      }
    } else {
      print('Login failed: ${response.statusCode}');
      print('Response: ${response.body}');
    }
  } catch (e) {
    print('Error: $e');
  }

  print('=== Test Complete ===');
}
