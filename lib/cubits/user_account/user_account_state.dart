import 'package:equatable/equatable.dart';

abstract class UserAccountState extends Equatable {
  const UserAccountState();

  @override
  List<Object> get props => [];
}

class UserAccountInitial extends UserAccountState {}

class UserAccountLoading extends UserAccountState {}

class UserAccountLoaded extends UserAccountState {
  final int totalReports;
  final int pendingReports;
  final int resolvedReports;
  final int inProgressReports;

  const UserAccountLoaded({
    required this.totalReports,
    required this.pendingReports,
    required this.resolvedReports,
    required this.inProgressReports,
  });

  @override
  List<Object> get props => [
        totalReports,
        pendingReports,
        resolvedReports,
        inProgressReports,
      ];
}

class UserAccountError extends UserAccountState {
  final String message;

  const UserAccountError(this.message);

  @override
  List<Object> get props => [message];
}
