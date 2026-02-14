part of 'my_contest_cubit.dart';

@immutable
sealed class MyContestState {}

final class MyContestInitial extends MyContestState {}

final class MyContestApiCalling extends MyContestState {}

final class MyContestLoading extends MyContestState {}

final class MyContestSucess extends MyContestState {
  final MySubscribeContestModel mySucbScribContestModel;
  final TeamModel teamModel;
  MyContestSucess(this.mySucbScribContestModel,this.teamModel);
}

final class MyContestFailure extends MyContestState {
  final String error;
  MyContestFailure(this.error);
}
