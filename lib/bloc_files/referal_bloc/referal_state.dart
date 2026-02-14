part of 'referal_cubit.dart';

@immutable
sealed class ReferalState {}

final class ReferalInitial extends ReferalState {}

final class ReferalAPI extends ReferalState {}

final class ReferalLoaded extends ReferalState {
  final dynamic data;
  ReferalLoaded(this.data);
}

final class ReferalDetailLoaded extends ReferalState {
  final dynamic data;
  ReferalDetailLoaded(this.data);
}

final class ReferalLoading extends ReferalState {
  ReferalLoading();
}

final class ReferalError extends ReferalState {
  final String error;
  ReferalError(this.error);
}

final class ReferalErrorCatch extends ReferalState {
  final String error;
  ReferalErrorCatch(this.error);
}
