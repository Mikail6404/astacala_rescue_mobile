// lib/services/auth_service.dart

import 'api_service.dart';

class AuthService {
  /// Get stored authentication token
  Future<String?> getStoredToken() async {
    return await ApiService.getAuthToken();
  }

  /// Store authentication token
  Future<void> storeToken(String token) async {
    await ApiService.setAuthToken(token);
  }

  /// Clear authentication token
  Future<void> clearToken() async {
    await ApiService.clearAuthToken();
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    final token = await getStoredToken();
    return token != null && token.isNotEmpty;
  }
}
