// Simple HTTP test to isolate the issue
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() async {
  print('=== DART HTTP CLIENT TEST ===');

  final client = http.Client();

  try {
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

    print('URL: $url');
    print('Headers: $headers');
    print('Body: $body');
    print('Body Length: ${body.length}');

    final response = await client.post(
      url,
      headers: headers,
      body: body,
    );

    print('Response Status: ${response.statusCode}');
    print('Response Headers: ${response.headers}');
    print('Response Body Length: ${response.body.length}');
    print('Response Body: ${response.body}');
  } catch (e) {
    print('Error: $e');
  } finally {
    client.close();
  }

  print('=== TEST COMPLETED ===');
  exit(0);
}
