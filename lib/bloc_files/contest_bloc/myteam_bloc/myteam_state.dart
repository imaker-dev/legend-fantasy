part of 'myteam_cubit.dart';

@immutable
sealed class MyteamState {}

final class MyteamInitial extends MyteamState {}

final class MyteamLoading extends MyteamState {}

final class MyteamApiCalling extends MyteamState {}
final class MyteamSucess extends MyteamState {
  final TeamModel teamModel;
  MyteamSucess(this.teamModel);
}
final class MyteamGuruTeamSucess extends MyteamState {
  final GuruTeamModel guruTeamModel;
  MyteamGuruTeamSucess(this.guruTeamModel);
}

final class MyteamFailure extends MyteamState {
  final String error;
  MyteamFailure(this.error);
}

final class MyteamSelectTeam extends MyteamState {
  final String selectId;
  MyteamSelectTeam(this.selectId);
}

final class MyTeamJoinContestSucess extends MyteamState{
  final CommonModel commonModel;
  MyTeamJoinContestSucess(this.commonModel);
}
