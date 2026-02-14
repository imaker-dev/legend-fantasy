part of 'player_stats_cubit.dart';

@immutable
sealed class PlayerStatsState {}

final class PlayerStatsInitial extends PlayerStatsState {}

final class PlayerStatsLoading extends PlayerStatsState {}
final class PlayerStatsApiCalling extends PlayerStatsState {}
final class PlayerStatsSucess extends PlayerStatsState {
  final PlayerStatsModel playerStatsModel;
  PlayerStatsSucess(this.playerStatsModel);
}
final class PlayerStatsFailure extends PlayerStatsState {
  final String error;
  PlayerStatsFailure(this.error);
}

