import 'dart:io';
import 'dart:convert';

// Test user login and forum posting
void main() async {
  print('=== Complete Forum Authentication Test ===');

  final client = HttpClient();
  String? authToken;

  try {
    // Step 1: Login with test user
    print('1. Testing login...');
    final loginRequest =
        await client.postUrl(Uri.parse('http://127.0.0.1:8000/api/auth/login'));
    loginRequest.headers.add('Content-Type', 'application/json');
    loginRequest.headers.add('Accept', 'application/json');

    final loginData = {
      'email': 'testuser@example.com',
      'password': 'password123',
    };

    loginRequest.write(json.encode(loginData));
    final loginResponse = await loginRequest.close();
    final loginResponseBody =
        await loginResponse.transform(utf8.decoder).join();

    print('Login Status: ${loginResponse.statusCode}');
    print('Login Response: $loginResponseBody');

    if (loginResponse.statusCode == 200) {
      final loginJson = json.decode(loginResponseBody);
      authToken = loginJson['data']['tokens']['accessToken'];
      print('✓ Login successful! Token: ${authToken?.substring(0, 20)}...');
    } else {
      print('✗ Login failed');
      return;
    }

    // Step 2: Test forum post with authentication
    print('\n2. Testing forum post with authentication...');
    final postRequest = await client
        .postUrl(Uri.parse('http://127.0.0.1:8000/api/disasters/1/forum'));
    postRequest.headers.add('Content-Type', 'application/json');
    postRequest.headers.add('Accept', 'application/json');
    postRequest.headers.add('Authorization', 'Bearer $authToken');

    final postData = {
      'message': 'Test forum message from API test',
      'message_type': 'text',
      'priority_level': 'normal',
    };

    postRequest.write(json.encode(postData));
    final postResponse = await postRequest.close();
    final postResponseBody = await postResponse.transform(utf8.decoder).join();

    print('Forum Post Status: ${postResponse.statusCode}');
    print('Forum Post Response: $postResponseBody');

    if (postResponse.statusCode == 201) {
      print('✓ Forum post successful!');
    } else {
      print('✗ Forum post failed');
    }
  } catch (e) {
    print('Error: $e');
  } finally {
    client.close();
  }

  print('\n=== Test Complete ===');
  print('Auth Token for testing: ${authToken ?? "None"}');
}
