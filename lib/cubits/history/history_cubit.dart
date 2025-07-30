import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:astacala_rescue_mobile/models/disaster_report.dart';
import 'package:astacala_rescue_mobile/services/history_service.dart';

// States
abstract class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object> get props => [];
}

class HistoryInitial extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<DisasterReport> reports;
  final HistoryUserStatistics statistics;
  final Pagination pagination;

  const HistoryLoaded({
    required this.reports,
    required this.statistics,
    required this.pagination,
  });

  @override
  List<Object> get props => [reports, statistics, pagination];

  HistoryLoaded copyWith({
    List<DisasterReport>? reports,
    HistoryUserStatistics? statistics,
    Pagination? pagination,
  }) {
    return HistoryLoaded(
      reports: reports ?? this.reports,
      statistics: statistics ?? this.statistics,
      pagination: pagination ?? this.pagination,
    );
  }
}

class HistoryError extends HistoryState {
  final String message;

  const HistoryError(this.message);

  @override
  List<Object> get props => [message];
}

// Cubit
class HistoryCubit extends Cubit<HistoryState> {
  final HistoryService _historyService;

  HistoryCubit(this._historyService) : super(HistoryInitial());

  Future<void> loadUserReports({
    int page = 1,
    String? status,
    String? disasterType,
    String? fromDate,
    String? toDate,
  }) async {
    try {
      emit(HistoryLoading());

      final response = await _historyService.getUserReports(
        page: page,
        status: status,
        disasterType: disasterType,
        fromDate: fromDate,
        toDate: toDate,
      );

      emit(HistoryLoaded(
        reports: response.reports,
        statistics: response.statistics,
        pagination: response.pagination,
      ));
    } catch (e) {
      print('HistoryCubit Error: $e');
      emit(HistoryError(e.toString()));
    }
  }

  Future<void> refreshReports() async {
    await loadUserReports();
  }

  Future<void> loadMoreReports() async {
    if (state is HistoryLoaded) {
      final currentState = state as HistoryLoaded;

      if (currentState.pagination.hasNextPage) {
        try {
          final response = await _historyService.getUserReports(
            page: currentState.pagination.currentPage + 1,
          );

          emit(currentState.copyWith(
            reports: [...currentState.reports, ...response.reports],
            pagination: response.pagination,
          ));
        } catch (e) {
          print('HistoryCubit Load More Error: $e');
          // Don't emit error state for load more failures
          // Just keep the current state
        }
      }
    }
  }

  Future<void> filterReports({
    String? status,
    String? disasterType,
    String? fromDate,
    String? toDate,
  }) async {
    await loadUserReports(
      status: status,
      disasterType: disasterType,
      fromDate: fromDate,
      toDate: toDate,
    );
  }

  void reset() {
    emit(HistoryInitial());
  }
}
