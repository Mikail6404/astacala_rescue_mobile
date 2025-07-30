// test/helpers/mock_data.dart

import 'package:astacala_rescue_mobile/models/user_profile_model.dart';
import 'package:astacala_rescue_mobile/models/disaster_report_card_model.dart';

/// Mock data for testing Astacala Rescue Mobile
class MockData {
  /// Test user data
  static const Map<String, dynamic> testUser = {
    'id': 'test-user-123',
    'name': 'Test User',
    'email': 'test@example.com',
    'role': 'VOLUNTEER',
    'isActive': true,
  };

  /// Test user profile
  static final UserProfileModel testUserProfile = UserProfileModel(
    id: 1,
    name: 'Test User',
    email: 'test@example.com',
    phone: '+628123456789',
    address: 'Test Address, Jakarta',
    profilePictureUrl: 'https://example.com/avatar.jpg',
    role: 'VOLUNTEER',
    organization: 'Test Organization',
    emergencyContacts: [
      {
        'name': 'Emergency Contact',
        'phone': '+628987654321',
        'relationship': 'Family'
      }
    ],
    joinedAt: '2024-01-01T00:00:00.000Z',
    isActive: true,
    lastLogin: '2024-07-24T10:00:00.000Z',
  );

  /// Dashboard statistics mock data
  static const Map<String, dynamic> dashboardStats = {
    'activeReports': 12,
    'readyTeams': 8,
    'totalVolunteers': 45,
    'recentActivity': [
      {
        'type': 'report_submitted',
        'title': 'Earthquake in Yogyakarta',
        'timestamp': '2025-07-21T14:20:00Z',
        'severity': 'CRITICAL'
      },
      {
        'type': 'team_deployed',
        'title': 'Rescue Team A deployed',
        'timestamp': '2025-07-21T13:15:00Z',
        'severity': 'HIGH'
      },
    ],
    'severityBreakdown': {'critical': 2, 'high': 4, 'medium': 6, 'low': 0},
    'disasterTypeBreakdown': {
      'flood': 8,
      'earthquake': 3,
      'fire': 1,
      'landslide': 0
    }
  };

  /// Mock disaster reports
  static final List<DisasterReportCardModel> testReports = [
    DisasterReportCardModel(
      id: 1,
      title: 'Gempa Bumi Cisompet Kota Garut',
      imageUrl: '', // Use empty string to trigger fallback
      commentCount: 12,
      weatherCondition: 'Cerah',
      temperature: 27,
    ),
    DisasterReportCardModel(
      id: 2,
      title: 'Tanggap Bencana Banjir di Bekasi',
      imageUrl: '', // Use empty string to trigger fallback
      commentCount: 8,
      weatherCondition: 'Hujan',
      temperature: 23,
    ),
    DisasterReportCardModel(
      id: 3,
      title: 'Kebakaran Hutan Gunung Lawu',
      imageUrl: '', // Use empty string to trigger fallback
      commentCount: 15,
      weatherCondition: 'Panas',
      temperature: 31,
    ),
  ];

  /// Mock emergency contacts
  static const List<Map<String, String>> mockEmergencyContacts = [
    {
      'name': 'Emergency Contact 1',
      'phone': '+628987654321',
      'relationship': 'Family'
    },
    {
      'name': 'Emergency Contact 2',
      'phone': '+628123456789',
      'relationship': 'Friend'
    }
  ];

  /// Mock API responses
  static const Map<String, dynamic> successResponse = {
    'success': true,
    'message': 'Operation successful',
    'data': {},
  };

  static const Map<String, dynamic> errorResponse = {
    'success': false,
    'message': 'Operation failed',
    'error': 'Test error message',
  };

  /// Mock form data
  static const Map<String, String> validLoginData = {
    'email': 'test@example.com',
    'password': 'password123',
  };

  static const Map<String, String> invalidLoginData = {
    'email': 'invalid@email',
    'password': '123',
  };

  static const Map<String, String> validRegisterData = {
    'name': 'Test User',
    'email': 'test@example.com',
    'password': 'password123',
    'passwordConfirmation': 'password123',
    'phone': '+628123456789',
    'organization': 'Test Organization',
  };

  /// Mock report data
  static const Map<String, dynamic> validReportData = {
    'teamName': 'Test Team Alpha',
    'disasterInfo': 'Test disaster description',
    'disasterType': 'EARTHQUAKE',
    'severity': 'HIGH',
    'location': {
      'latitude': -6.2088,
      'longitude': 106.8456,
      'address': 'Jakarta, Indonesia',
    },
    'weatherCondition': 'Clear',
    'estimatedAffected': 100,
  };

  /// Mock GPS location
  static const Map<String, double> testLocation = {
    'latitude': -6.2088,
    'longitude': 106.8456,
  };

  /// HTTP status codes for testing
  static const int statusOk = 200;
  static const int statusCreated = 201;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusNotFound = 404;
  static const int statusInternalServerError = 500;

  /// Timeout durations for testing
  static const Duration shortTimeout = Duration(milliseconds: 100);
  static const Duration normalTimeout = Duration(seconds: 1);
  static const Duration longTimeout = Duration(seconds: 5);
}
