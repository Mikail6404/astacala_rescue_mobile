import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/history_service.dart';
import 'user_account_state.dart';

class UserAccountCubit extends Cubit<UserAccountState> {
  final HistoryService _historyService;

  UserAccountCubit(this._historyService) : super(UserAccountInitial());

  Future<void> loadUserStatistics() async {
    emit(UserAccountLoading());

    try {
      // Fetch first page to get user statistics
      final response = await _historyService.getUserReports(
        page: 1,
        limit: 1, // We only need statistics, so minimal data
      );

      emit(UserAccountLoaded(
        totalReports: response.statistics.totalReports,
        pendingReports: response.statistics.pendingReports,
        resolvedReports: response.statistics.resolvedReports,
        inProgressReports: response.statistics.inProgressReports,
      ));
    } catch (e) {
      emit(UserAccountError(e.toString()));
    }
  }

  Future<void> refreshStatistics() async {
    await loadUserStatistics();
  }
}
