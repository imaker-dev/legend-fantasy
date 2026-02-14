part of 'dashboard_cubit.dart';

@immutable
sealed class DashboardState {}

final class DashboardInitial extends DashboardState {
  final int index;
  DashboardInitial(this.index);
}
final class DashboardUserData extends DashboardState {
  final dynamic data;
  DashboardUserData(this.data);
}
final class DashboardLoading extends DashboardState {
  DashboardLoading();
}
final class DashboardAPI extends DashboardState {}
final class DashboardError extends DashboardState {
  final String error;
  DashboardError(this.error);
}