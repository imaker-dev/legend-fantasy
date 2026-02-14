part of 'leaderboard_cubit.dart';

@immutable
sealed class LeaderboardState {}

final class LeaderboardInitial extends LeaderboardState {}
final class LeaderboardLoading extends LeaderboardState {}
final class LeaderboardApiCalling extends LeaderboardState {}
final class LeaderboardSucess extends LeaderboardState {
  final LeaderboardModel leaderboardModel;
  LeaderboardSucess(this.leaderboardModel);
}
final class LeaderboardFailure extends LeaderboardState {
  final String error;
  LeaderboardFailure(this.error);
}
final class LeaderboardPdfSucess extends LeaderboardState {
  final LeaderboardModel leaderboardModel;
  LeaderboardPdfSucess(this.leaderboardModel);
}