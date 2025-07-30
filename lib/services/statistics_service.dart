import '../models/user_statistics.dart';
import 'api_service.dart';
import 'history_service.dart';

class StatisticsService {
  final HistoryService _historyService = HistoryService();

  Future<UserStatistics?> getUserStatistics() async {
    try {
      // Get user-specific statistics from the history service
      final userReportsResponse =
          await _historyService.getUserReports(limit: 1);

      // Extract user statistics from the response
      final userStats = userReportsResponse.statistics;

      // Return user-specific statistics
      return UserStatistics(
        totalReports: userStats.totalReports,
        helpedPeople:
            userStats.resolvedReports, // Use resolved reports as helped people
      );
    } catch (e) {
      print('Error fetching user statistics: $e');

      // Try fallback to dashboard statistics
      try {
        final response = await ApiService.getDashboardStatistics();
        final data = response['data'] ?? response;
        return UserStatistics.fromJson(data);
      } catch (fallbackError) {
        print('Fallback statistics also failed: $fallbackError');
        // Return default statistics if both API calls fail
        return const UserStatistics(
          totalReports: 0,
          helpedPeople: 0,
        );
      }
    }
  }

  // Keep the old method for backward compatibility
  Future<UserStatistics?> getDashboardStatistics() async {
    try {
      final response = await ApiService.getDashboardStatistics();
      final data = response['data'] ?? response;
      return UserStatistics.fromJson(data);
    } catch (e) {
      print('Error fetching dashboard statistics: $e');
      return const UserStatistics(
        totalReports: 0,
        helpedPeople: 0,
      );
    }
  }
}
