import 'dart:io';
import 'dart:convert';

// Simple test to check SharedPreferences file for auth token
void main() async {
  print('=== Authentication Token Check ===');

  // Check for SharedPreferences data on Windows
  try {
    // Typical SharedPreferences storage locations on Windows
    final paths = [
      'C:\\Users\\${Platform.environment['USERNAME']}\\AppData\\Roaming\\astacala_rescue_mobile\\shared_preferences\\FlutterSecureStorage',
      'C:\\Users\\${Platform.environment['USERNAME']}\\AppData\\Local\\astacala_rescue_mobile',
      'C:\\Users\\${Platform.environment['USERNAME']}\\AppData\\Local\\Google\\Chrome\\User Data\\Default\\Local Storage\\leveldb',
    ];

    print('Checking potential storage locations...');
    for (final path in paths) {
      print('Checking: $path');
      final dir = Directory(path);
      if (await dir.exists()) {
        print('  ✓ Directory exists');
        final files = await dir.list().toList();
        for (final file in files) {
          print('  - ${file.path}');
        }
      } else {
        print('  ✗ Directory not found');
      }
    }

    // Check current directory for any config files
    print('\nChecking current directory for auth files...');
    final currentDir = Directory.current;
    final files = await currentDir.list(recursive: false).toList();

    for (final file in files) {
      if (file.path.contains('auth') ||
          file.path.contains('token') ||
          file.path.contains('prefs') ||
          file.path.contains('.json')) {
        print('Found potential auth file: ${file.path}');
      }
    }
  } catch (e) {
    print('Error checking storage: $e');
  }

  print('\n=== Test Complete ===');
}
