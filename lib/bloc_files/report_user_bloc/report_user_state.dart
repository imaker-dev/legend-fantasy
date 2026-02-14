part of 'report_user_cubit.dart';

@immutable
sealed class ReportUserState {}

final class ReportUserInitial extends ReportUserState {}

final class ReportUserApiCalling extends ReportUserState {}

final class ReportUserLoading extends ReportUserState {}

final class ReportUserSucess extends ReportUserState {
  final String sucessMessage;
  ReportUserSucess(this.sucessMessage);
}

final class ReportUserFailure extends ReportUserState {
  final String error;
  ReportUserFailure(this.error);
}
