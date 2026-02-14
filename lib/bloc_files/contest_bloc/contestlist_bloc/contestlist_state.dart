part of 'contestlist_cubit.dart';

@immutable
sealed class ContestlistState {}

final class ContestlistInitial extends ContestlistState {}

final class ContestlistApiCalling extends ContestlistState {}

final class ContestlistLoading extends ContestlistState {}

final class ContestChallengeNotifySucess extends ContestlistState {

}

final class ContestlistFailure extends ContestlistState {
  final String error;
  ContestlistFailure(this.error);
}

final class ContestlistSucess extends ContestlistState {
  final ContestModel contestModel;
  final TeamModel teamModel;
  ContestlistSucess(this.contestModel, this.teamModel);
}

final class ContestlistFilter extends ContestlistState {
  final ContestModel contestModel;
  ContestlistFilter(this.contestModel,);
}

final class ContestListJoinContestSucess extends ContestlistState {
  final CommonModel commonModel;
  ContestListJoinContestSucess(this.commonModel);
}

final class ContestPrizePoolSucess extends ContestlistState {
   final PrivateContestPrizePoolModel privateContestPrizePoolModel;
   ContestPrizePoolSucess(this.privateContestPrizePoolModel);
}

final class ContestMatchDetailsGetSucessState extends ContestlistState{
  final UpcomingMatchData upcomingMatchData;
  ContestMatchDetailsGetSucessState(this.upcomingMatchData);
}

final class ContestDiscountGetSucess extends ContestlistState{
  final CommonModel commonModel;
  ContestDiscountGetSucess(this.commonModel);
}

