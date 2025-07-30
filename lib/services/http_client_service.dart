// package:astacala_rescue_mobile/services/http_client_service.dart

import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

class HttpClientService {
  // Backend API base URL - Dynamic based on platform
  static String get baseUrl {
    if (kIsWeb) {
      // For web, use localhost
      return 'http://127.0.0.1:8000/api';
    } else if (Platform.isAndroid) {
      // For Android emulator, use 10.0.2.2 (maps to host's localhost)
      return 'http://10.0.2.2:8000/api';
    } else {
      // For iOS simulator and other platforms, use 127.0.0.1 instead of localhost
      return 'http://127.0.0.1:8000/api';
    }
  }

  // HTTP client instance with timeout
  static final http.Client _client = http.Client();

  // Request timeout duration
  static const Duration _requestTimeout = Duration(seconds: 15);

  // Authentication token storage key (same as ApiService)
  static const String _tokenKey = 'auth_token';

  /// Get stored authentication token
  Future<String?> getAuthToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);
      return token;
    } catch (e) {
      debugPrint('HttpClientService: SharedPreferences not available: $e');
      return null;
    }
  }

  /// Get headers with authentication
  Future<Map<String, String>> _getHeaders({bool includeAuth = true}) async {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (includeAuth) {
      final token = await getAuthToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  /// GET request
  Future<http.Response> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = await _getHeaders();

    try {
      final response =
          await _client.get(url, headers: headers).timeout(_requestTimeout);
      return response;
    } catch (e) {
      debugPrint('HttpClientService GET error: $e');
      rethrow;
    }
  }

  /// POST request
  Future<http.Response> post(String endpoint, {String? body}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = await _getHeaders();

    try {
      final response = await _client
          .post(url, headers: headers, body: body)
          .timeout(_requestTimeout);
      return response;
    } catch (e) {
      debugPrint('HttpClientService POST error: $e');
      rethrow;
    }
  }

  /// PUT request
  Future<http.Response> put(String endpoint, {String? body}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = await _getHeaders();

    try {
      final response = await _client
          .put(url, headers: headers, body: body)
          .timeout(_requestTimeout);
      return response;
    } catch (e) {
      debugPrint('HttpClientService PUT error: $e');
      rethrow;
    }
  }

  /// DELETE request
  Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = await _getHeaders();

    try {
      final response =
          await _client.delete(url, headers: headers).timeout(_requestTimeout);
      return response;
    } catch (e) {
      debugPrint('HttpClientService DELETE error: $e');
      rethrow;
    }
  }
}
