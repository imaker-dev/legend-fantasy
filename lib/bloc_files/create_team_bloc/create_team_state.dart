part of 'create_team_cubit.dart';

@immutable
sealed class CreateTeamState {}

final class CreateTeamInitial extends CreateTeamState {}

final class CreateTeamApiCall extends CreateTeamState {}

final class CreateTeamApiLoading extends CreateTeamState {}

final class CreateTeamApiSucess extends CreateTeamState {
  final PlayerModel playerModel;
  final List<Players> allRounder;
  final List<Players> wicketKeeper;
  final List<Players> batsman;
  final List<Players> bowler;
  final List<Players> benchAllRounder;
  final List<Players> benchWicketKeeper;
  final List<Players> benchBatsman;
  final List<Players> benchBowler;
  final List<Players> unannAllRounder;
  final List<Players> unannWicketKeeper;
  final List<Players> unannBatsman;
  final List<Players> unannBowler;
  CreateTeamApiSucess(
      this.playerModel,
      this.allRounder,
      this.wicketKeeper,
      this.batsman,
      this.bowler,
      this.benchAllRounder,
      this.benchWicketKeeper,
      this.benchBatsman,
      this.benchBowler,
      this.unannAllRounder,
      this.unannWicketKeeper,
      this.unannBatsman,
      this.unannBowler);
}

final class CreateTeamApiFailure extends CreateTeamState {
  final String error;
  CreateTeamApiFailure(this.error);
}

final class CreateTeamSelectCaptain extends CreateTeamState {
  final String captainId;
  CreateTeamSelectCaptain(this.captainId);
}

final class CreateTeamSelectViceCaptain extends CreateTeamState {
  final String viceCaptainId;
  CreateTeamSelectViceCaptain(this.viceCaptainId);
}

final class CreateTeamNavigate extends CreateTeamState {
  final CommonModel commonModel;
  final List<String> teamIds;
  CreateTeamNavigate(this.commonModel, this.teamIds);
}

final class CreateTeamAddPlayer extends CreateTeamState {
  final Players players;
  CreateTeamAddPlayer(this.players);
}

final class CreateTeamRemovePlayer extends CreateTeamState {
  final Players players;
  CreateTeamRemovePlayer(this.players);
}

final class CreateTeamGetTeam extends CreateTeamState {
  final TeamModel teamModel;
  final int wkCount;
  final int allRounderCount;
  final int bowlerCount;
  final int battersCount;

  CreateTeamGetTeam(this.teamModel, this.wkCount, this.allRounderCount,
      this.bowlerCount, this.battersCount);
}

final class TeamPreviewGetSucessState extends CreateTeamState {
  final TeamPreviewDetailsModel teamPreviewDetailsModel;
  final int team1SelectPlayerCount;
  final int team2SelectPlayerCount;
  final int sportTab;
  final bool isPastTeam;
  final List<Players> wkList;
  final List<Players> allRounderList;
  final List<Players> batsmanList;
  final List<Players> bowlingList;
  final double creditCount;


  TeamPreviewGetSucessState(
    this.teamPreviewDetailsModel,
    this.team1SelectPlayerCount,
    this.team2SelectPlayerCount,
      this.sportTab,
      this.isPastTeam,
      this.allRounderList,
      this.batsmanList,
      this.bowlingList,
      this.creditCount,
      this.wkList,
      );
}
