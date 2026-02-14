part of 'statement_cubit.dart';

@immutable
sealed class StatementState {}

final class StatementInitial extends StatementState {}
final class StatementLoaded extends StatementState {
  final dynamic data;
  StatementLoaded(this.data);
}
final class StatementLoading extends StatementState {}
final class StatementError extends StatementState {
  final String error;
  StatementError(this.error);
}
final class StatementFailure extends StatementState {
  final String error;
  StatementFailure(this.error);
}
final class StatementLoadedList extends StatementState {
  final dynamic data;
  StatementLoadedList(this.data);
}
