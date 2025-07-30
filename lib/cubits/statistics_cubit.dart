import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/user_statistics.dart';
import '../services/statistics_service.dart';

class StatisticsState {
  final UserStatistics? statistics;
  final bool isLoading;
  final String? error;

  const StatisticsState({
    this.statistics,
    this.isLoading = false,
    this.error,
  });

  StatisticsState copyWith({
    UserStatistics? statistics,
    bool? isLoading,
    String? error,
  }) {
    return StatisticsState(
      statistics: statistics ?? this.statistics,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class StatisticsCubit extends Cubit<StatisticsState> {
  final StatisticsService _statisticsService;

  StatisticsCubit(this._statisticsService) : super(const StatisticsState());

  Future<void> loadStatistics() async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final statistics = await _statisticsService.getUserStatistics();
      emit(state.copyWith(
        statistics: statistics,
        isLoading: false,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
        statistics: const UserStatistics(totalReports: 0, helpedPeople: 0),
      ));
    }
  }

  void clearError() {
    emit(state.copyWith(error: null));
  }
}
