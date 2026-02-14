part of 'login_bloc_cubit.dart';

@immutable
sealed class LoginBlocState {}

final class LoginBlocInitial extends LoginBlocState {}

final class LoginBlocChanged extends LoginBlocState {
  final bool isScrolledToBottom;
  final bool ageConfirmCheckbox;
  LoginBlocChanged(this.isScrolledToBottom, this.ageConfirmCheckbox);
}

final class LoginBlocLocation extends LoginBlocState {}

final class LoginLoading extends LoginBlocState {
  final bool isLoading;
  LoginLoading(this.isLoading);
}

final class LoginLoaded extends LoginBlocState {
  final dynamic data;
  LoginLoaded(this.data);
}

final class LoginSuccess extends LoginBlocState {
  final dynamic data;
  LoginSuccess(this.data);
}

final class VPNState extends LoginBlocState {
  final dynamic data;
  VPNState(this.data);
}

final class GetLocationState extends LoginBlocState {
  final Position position;
  GetLocationState(this.position);
}

final class GetLocationSettingState extends LoginBlocState {
  final Position position;
  GetLocationSettingState(this.position);
}

final class LoginError extends LoginBlocState {
  final String error;
  LoginError(this.error);
}

final class LoginDeActive extends LoginBlocState {
  final String error;
  LoginDeActive(this.error);
}

final class LoginSocialLoaded extends LoginBlocState {
  final dynamic data;
  LoginSocialLoaded(this.data);
}

final class LoginOtpGet extends LoginBlocState {
  final String otp;
  LoginOtpGet(this.otp);
}
