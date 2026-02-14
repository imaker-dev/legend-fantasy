part of 'comman_cubit.dart';

@immutable
sealed class CommanState {}

final class CommanInitial extends CommanState {}
final class CommanApiCalling extends CommanState {}
final class CommanLoading extends CommanState {}
final class CommanSucess extends CommanState {
  final Map<String,dynamic> data;
  CommanSucess(this.data);
}

final class CommanSportSucess extends CommanState {
  final dynamic data;
  final SportModel sportModel;
  CommanSportSucess(this.data,this.sportModel);
}

final class CommanFailure extends CommanState {
  final String error;
  CommanFailure(this.error);
}
