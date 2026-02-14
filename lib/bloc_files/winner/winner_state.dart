part of 'winner_cubit.dart';

@immutable
sealed class WinnerState {}

final class WinnerInitial extends WinnerState {}
final class WinnerLoading extends WinnerState {}
final class WinnerData extends WinnerState {
  final dynamic data;
  WinnerData(this.data);
}
final class WinnerError extends WinnerState {
  final String message;
  WinnerError(this.message);
}
final class WinnerApi extends WinnerState {}
final class NoInternetConnection extends WinnerState {}