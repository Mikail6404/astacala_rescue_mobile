import 'package:astacala_rescue_mobile/services/http_client_service.dart';

void main() async {
  print('🔧 DEBUG: Checking authentication status');

  final httpClient = HttpClientService();
  final token = await httpClient.getAuthToken();

  if (token != null) {
    print('✅ Auth token found: ${token.substring(0, 20)}...');
  } else {
    print('❌ No auth token found - user not authenticated');
  }

  print('🌐 Base URL: ${HttpClientService.baseUrl}');

  // Test a simple GET request to check API connectivity
  try {
    print('🔧 Testing API connectivity...');
    final response = await httpClient.get('/disasters');
    print('📊 API Response Status: ${response.statusCode}');
    print('📊 API Response Body Length: ${response.body.length} characters');

    if (response.statusCode == 401) {
      print('❌ Authentication required - this is why forum posting fails');
    } else if (response.statusCode == 200) {
      print('✅ API connectivity works');
    }
  } catch (e) {
    print('❌ API connectivity error: $e');
  }
}
