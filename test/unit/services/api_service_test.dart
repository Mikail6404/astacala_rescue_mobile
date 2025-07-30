// test/unit/services/api_service_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:astacala_rescue_mobile/services/api_service.dart';
import '../../helpers/mock_data.dart';
import 'api_service_test.mocks.dart';

// Generate mocks
@GenerateMocks([http.Client])
void main() {
  group('ApiService Unit Tests', () {
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
    });

    group('Authentication Tests', () {
      test('login should return success response with valid credentials', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "message": "Login successful",
          "data": {
            "user": {
              "id": "test-user-123",
              "name": "Test User",
              "email": "test@example.com",
              "role": "VOLUNTEER"
            },
            "tokens": {
              "accessToken": "mock-jwt-token",
              "tokenType": "Bearer",
              "expiresIn": 3600
            }
          }
        }
        ''';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act
        final result = await ApiService.login(
          email: MockData.validLoginData['email']!,
          password: MockData.validLoginData['password']!,
        );

        // Assert
        expect(result['success'], true);
        expect(result['message'], 'Login successful');
        expect(result['data']['user']['email'], 'test@example.com');
        expect(result['data']['tokens']['accessToken'], 'mock-jwt-token');
      });

      test('login should throw exception with invalid credentials', () async {
        // Arrange
        const responseBody = '''
        {
          "success": false,
          "message": "Invalid credentials"
        }
        ''';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 401));

        // Act & Assert
        expect(
          () => ApiService.login(
            email: MockData.invalidLoginData['email']!,
            password: MockData.invalidLoginData['password']!,
          ),
          throwsException,
        );
      });

      test('register should return success response with valid data', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "message": "User registered successfully",
          "data": {
            "user": {
              "id": "new-user-123",
              "name": "Test User",
              "email": "test@example.com",
              "role": "VOLUNTEER"
            },
            "tokens": {
              "accessToken": "mock-jwt-token",
              "tokenType": "Bearer",
              "expiresIn": 3600
            }
          }
        }
        ''';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 201));

        // Act
        final result = await ApiService.register(
          name: MockData.validRegisterData['name']!,
          email: MockData.validRegisterData['email']!,
          password: MockData.validRegisterData['password']!,
          passwordConfirmation: MockData.validRegisterData['passwordConfirmation']!,
          phone: MockData.validRegisterData['phone'],
          organization: MockData.validRegisterData['organization'],
        );

        // Assert
        expect(result['success'], true);
        expect(result['message'], 'User registered successfully');
        expect(result['data']['user']['name'], 'Test User');
      });

      test('logout should return success response', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "message": "Logged out successfully"
        }
        ''';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act
        final result = await ApiService.logout();

        // Assert
        expect(result['success'], true);
        expect(result['message'], 'Logged out successfully');
      });
    });

    group('Report Management Tests', () {
      test('submitDisasterReport should return success response', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "message": "Report submitted successfully",
          "data": {
            "reportId": "report-123",
            "status": "PENDING",
            "submittedAt": "2025-07-21T10:30:00Z"
          }
        }
        ''';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 201));

        // Act
        final result = await ApiService.submitDisasterReport(
          title: 'Test Disaster Report',
          description: 'Test disaster description',
          type: 'EARTHQUAKE',
          severity: 'HIGH',
          latitude: MockData.testLocation['latitude']!,
          longitude: MockData.testLocation['longitude']!,
          locationName: 'Jakarta, Indonesia',
          estimatedAffected: 100,
          teamName: 'Test Team Alpha',
          weatherCondition: 'Clear',
        );

        // Assert
        expect(result['success'], true);
        expect(result['message'], 'Report submitted successfully');
        expect(result['data']['reportId'], 'report-123');
      });

      test('getDisasterReports should return list of reports', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "data": {
            "reports": [
              {
                "id": "report-1",
                "title": "Test Report 1",
                "type": "EARTHQUAKE",
                "severity": "HIGH"
              },
              {
                "id": "report-2",
                "title": "Test Report 2",
                "type": "FLOOD",
                "severity": "MEDIUM"
              }
            ]
          }
        }
        ''';

        when(mockClient.get(
          any,
          headers: anyNamed('headers'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act
        final result = await ApiService.getDisasterReports();

        // Assert
        expect(result['success'], true);
        expect(result['data']['reports'], isA<List>());
        expect(result['data']['reports'].length, 2);
      });

      test('getDashboardStatistics should return dashboard data', () async {
        // Arrange
        final responseBody = '''
        {
          "success": true,
          "data": {
            "activeReports": 12,
            "readyTeams": 8,
            "totalVolunteers": 45
          }
        }
        ''';

        when(mockClient.get(
          any,
          headers: anyNamed('headers'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act
        final result = await ApiService.getDashboardStatistics();

        // Assert
        expect(result['success'], true);
        expect(result['data']['activeReports'], 12);
        expect(result['data']['readyTeams'], 8);
        expect(result['data']['totalVolunteers'], 45);
      });
    });

    group('Profile Management Tests', () {
      test('getUserProfile should return user profile data', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "data": {
            "id": "user-123",
            "name": "Test User",
            "email": "test@example.com",
            "phone": "+628123456789",
            "role": "VOLUNTEER"
          }
        }
        ''';

        when(mockClient.get(
          any,
          headers: anyNamed('headers'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act
        final result = await ApiService.getUserProfile();

        // Assert
        expect(result['success'], true);
        expect(result['data']['name'], 'Test User');
        expect(result['data']['email'], 'test@example.com');
      });

      test('updateUserProfile should return success response', () async {
        // Arrange
        const responseBody = '''
        {
          "success": true,
          "message": "Profile updated successfully",
          "data": {
            "id": "user-123",
            "name": "Updated Test User"
          }
        }
        ''';

        when(mockClient.put(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act
        final result = await ApiService.updateUserProfile({
          'name': 'Updated Test User',
          'phone': '+628123456789',
        });

        // Assert
        expect(result['success'], true);
        expect(result['message'], 'Profile updated successfully');
      });
    });

    group('Error Handling Tests', () {
      test('should handle network timeout', () async {
        // Arrange
        when(mockClient.post(any, headers: anyNamed('headers'), body: anyNamed('body')))
            .thenThrow(Exception('Connection timeout'));

        // Act & Assert
        expect(
          () => ApiService.login(email: 'test@example.com', password: 'password'),
          throwsException,
        );
      });

      test('should handle server error response', () async {
        // Arrange
        const responseBody = '''
        {
          "success": false,
          "message": "Internal server error"
        }
        ''';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 500));

        // Act & Assert
        expect(
          () => ApiService.login(email: 'test@example.com', password: 'password'),
          throwsException,
        );
      });

      test('should handle invalid JSON response', () async {
        // Arrange
        const responseBody = 'Invalid JSON response';

        when(mockClient.post(
          any,
          headers: anyNamed('headers'),
          body: anyNamed('body'),
        )).thenAnswer((_) async => http.Response(responseBody, 200));

        // Act & Assert
        expect(
          () => ApiService.login(email: 'test@example.com', password: 'password'),
          throwsException,
        );
      });
    });

    group('Token Management Tests', () {
      test('should store and retrieve auth token', () async {
        // This would test SharedPreferences token storage
        // Implementation depends on your token storage mechanism
        
        // Test token storage
        await ApiService.setAuthToken('test-token');
        
        // Test token retrieval
        final token = await ApiService.getAuthToken();
        expect(token, 'test-token');
        
        // Test token clearing
        await ApiService.clearAuthToken();
        final clearedToken = await ApiService.getAuthToken();
        expect(clearedToken, isNull);
      });
    });
  });
}
