import 'dart:io';
import 'dart:convert';

// Simple test to check forum API endpoint
void main() async {
  print('=== Forum API Test ===');

  final client = HttpClient();

  try {
    // Test basic connectivity to backend
    print('1. Testing backend connectivity...');
    final request = await client.getUrl(Uri.parse('http://127.0.0.1:8000/api'));
    request.headers.add('Content-Type', 'application/json');
    final response = await request.close();
    final responseBody = await response.transform(utf8.decoder).join();

    print('Status: ${response.statusCode}');
    print('Response: $responseBody');

    // Test forum endpoint with dummy data (this will fail due to auth, but we'll see the error)
    print('\n2. Testing forum endpoint...');
    final postRequest = await client
        .postUrl(Uri.parse('http://127.0.0.1:8000/api/disasters/1/forum'));
    postRequest.headers.add('Content-Type', 'application/json');
    postRequest.headers.add('Accept', 'application/json');

    final postData = {
      'message': 'Test message',
      'message_type': 'text',
      'priority_level': 'normal',
    };

    postRequest.write(json.encode(postData));
    final postResponse = await postRequest.close();
    final postResponseBody = await postResponse.transform(utf8.decoder).join();

    print('Status: ${postResponse.statusCode}');
    print('Response: $postResponseBody');
  } catch (e) {
    print('Error: $e');
  } finally {
    client.close();
  }

  print('\n=== Test Complete ===');
}
