import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:astacala_rescue_mobile/models/disaster_report.dart';
import 'package:astacala_rescue_mobile/services/auth_service.dart';

class UserReportsResponse {
  final List<DisasterReport> reports;
  final HistoryUserStatistics statistics;
  final Pagination pagination;

  UserReportsResponse({
    required this.reports,
    required this.statistics,
    required this.pagination,
  });

  factory UserReportsResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return UserReportsResponse(
      reports: (data['reports'] as List)
          .map((item) => DisasterReport.fromJson(item))
          .toList(),
      statistics: HistoryUserStatistics.fromJson(data['statistics']),
      pagination: Pagination.fromJson(data['pagination']),
    );
  }
}

class HistoryUserStatistics {
  final int totalReports;
  final int pendingReports;
  final int resolvedReports;
  final int inProgressReports;

  HistoryUserStatistics({
    required this.totalReports,
    required this.pendingReports,
    required this.resolvedReports,
    required this.inProgressReports,
  });

  factory HistoryUserStatistics.fromJson(Map<String, dynamic> json) {
    return HistoryUserStatistics(
      totalReports: json['total_reports'] ?? 0,
      pendingReports: json['pending_reports'] ?? 0,
      resolvedReports: json['resolved_reports'] ?? 0,
      inProgressReports: json['in_progress_reports'] ?? 0,
    );
  }
}

class Pagination {
  final int currentPage;
  final int totalPages;
  final int totalReports;
  final bool hasNextPage;
  final bool hasPreviousPage;

  Pagination({
    required this.currentPage,
    required this.totalPages,
    required this.totalReports,
    required this.hasNextPage,
    required this.hasPreviousPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      currentPage: json['currentPage'] ?? 1,
      totalPages: json['totalPages'] ?? 1,
      totalReports: json['totalReports'] ?? 0,
      hasNextPage: json['hasNextPage'] ?? false,
      hasPreviousPage: json['hasPreviousPage'] ?? false,
    );
  }
}

class HistoryService {
  static const String baseUrl = 'http://localhost:8000/api';
  final AuthService _authService = AuthService();

  Future<UserReportsResponse> getUserReports({
    int page = 1,
    int limit = 20,
    String? status,
    String? disasterType,
    String? fromDate,
    String? toDate,
  }) async {
    try {
      final token = await _authService.getStoredToken();
      if (token == null) {
        throw Exception('Token tidak ditemukan. Silakan login kembali.');
      }

      // Build query parameters
      final queryParams = <String, String>{
        'page': page.toString(),
        'limit': limit.toString(),
      };

      if (status != null) queryParams['status'] = status;
      if (disasterType != null) queryParams['disaster_type'] = disasterType;
      if (fromDate != null) queryParams['from_date'] = fromDate;
      if (toDate != null) queryParams['to_date'] = toDate;

      final uri = Uri.parse('$baseUrl/users/reports').replace(
        queryParameters: queryParams,
      );

      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      print('History Service Response Status: ${response.statusCode}');
      print('History Service Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        if (responseData['success'] == true) {
          return UserReportsResponse.fromJson(responseData);
        } else {
          throw Exception(
              responseData['message'] ?? 'Gagal memuat riwayat laporan');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Sesi telah berakhir. Silakan login kembali.');
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Gagal memuat riwayat laporan');
      }
    } catch (e) {
      print('History Service Error: $e');
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception(
            'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      rethrow;
    }
  }

  Future<DisasterReport> getReportDetails(int reportId) async {
    try {
      final token = await _authService.getStoredToken();
      if (token == null) {
        throw Exception('Token tidak ditemukan. Silakan login kembali.');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/disasters/reports/$reportId'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);

        if (responseData['success'] == true) {
          return DisasterReport.fromJson(responseData['data']);
        } else {
          throw Exception(
              responseData['message'] ?? 'Gagal memuat detail laporan');
        }
      } else if (response.statusCode == 401) {
        throw Exception('Sesi telah berakhir. Silakan login kembali.');
      } else {
        final errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Gagal memuat detail laporan');
      }
    } catch (e) {
      print('History Service Error (Report Details): $e');
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception(
            'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
      }
      rethrow;
    }
  }
}
