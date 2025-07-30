import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:astacala_rescue_mobile/services/api_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  print('🔧 DEBUG: Checking authentication status...');

  try {
    // Check token from SharedPreferences directly
    final prefs = await SharedPreferences.getInstance();
    final tokenFromPrefs = prefs.getString('auth_token');
    print(
        '🔧 DEBUG: Token from SharedPreferences: ${tokenFromPrefs?.substring(0, 50)}...');

    // Check token from ApiService
    final tokenFromApiService = await ApiService.getAuthToken();
    print(
        '🔧 DEBUG: Token from ApiService: ${tokenFromApiService?.substring(0, 50)}...');

    if (tokenFromApiService != null) {
      print('✅ User is authenticated');
      print('💡 You can now try using the forum feature in the app');
    } else {
      print('❌ User is NOT authenticated');
      print('💡 Please log in first before using the forum feature');
    }
  } catch (e) {
    print('❌ Error checking authentication: $e');
  }
}
