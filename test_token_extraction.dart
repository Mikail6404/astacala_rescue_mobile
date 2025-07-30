import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  // Test login to get token
  final loginResponse = await http.post(
    Uri.parse('http://127.0.0.1:8000/api/auth/login'),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'User-Agent': 'Astacala-Rescue-Mobile/1.0.0 (Flutter; Dart)',
    },
    body: json.encode({
      'email': 'test@example.com',
      'password': 'password123',
    }),
  );

  print('Login Status: ${loginResponse.statusCode}');
  print('Login Response: ${loginResponse.body}');

  if (loginResponse.statusCode == 200) {
    final response = json.decode(loginResponse.body);
    print('Response structure: ${response.toString()}');

    // Extract token
    String? token;
    if (response['data'] != null &&
        response['data']['tokens'] != null &&
        response['data']['tokens']['accessToken'] != null) {
      token = response['data']['tokens']['accessToken'];
      print('Token extracted: ${token?.substring(0, 20)}...');
    }

    if (token != null) {
      // Test protected endpoint
      final protectedResponse = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/users/profile'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'User-Agent': 'Astacala-Rescue-Mobile/1.0.0 (Flutter; Dart)',
          'Authorization': 'Bearer $token',
        },
      );

      print('Protected endpoint Status: ${protectedResponse.statusCode}');
      print('Protected endpoint Response: ${protectedResponse.body}');
    }
  }
}
