part of 'live_score_cubit.dart';

@immutable
sealed class LiveScoreState {}

final class LiveScoreInitial extends LiveScoreState {}

final class LiveScoreData extends LiveScoreState {
  final dynamic data;
  LiveScoreData(this.data);
}

final class LiveScoreLoading extends LiveScoreState {}
final class NoInternetConnection extends LiveScoreState {}

final class LiveScoreAPI extends LiveScoreState {}

final class LiveScoreError extends LiveScoreState {
  final String error;
  LiveScoreError(this.error);
}

final class LiveScoreGetTeam extends LiveScoreState {
  final dynamic data;
  final TeamModel teamModel;
  LiveScoreGetTeam(this.data, this.teamModel);
}

final class LiveScoreSelectTeam extends LiveScoreState {
  final TeamData teamData;
  LiveScoreSelectTeam(this.teamData);
}
