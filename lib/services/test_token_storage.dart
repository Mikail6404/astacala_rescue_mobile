// Test Token Storage
// Purpose: Provide persistent token storage for integration tests
// This avoids issues with static variables being reset during test execution

String? _globalTestToken;

class TestTokenStorage {
  static String? get token => _globalTestToken;

  static void setToken(String? token) {
    _globalTestToken = token;
    print(
        'DEBUG TestTokenStorage: Token set to: ${token?.substring(0, 20) ?? 'null'}...');
  }

  static void clearToken() {
    _globalTestToken = null;
    print('DEBUG TestTokenStorage: Token cleared');
  }

  static bool get hasToken => _globalTestToken != null;
}
