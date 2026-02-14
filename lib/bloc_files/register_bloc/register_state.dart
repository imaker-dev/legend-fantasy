part of 'register_cubit.dart';

@immutable
sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}

final class RegisterChanged extends RegisterState {
  final bool ageConfirmCheckbox;
  RegisterChanged(this.ageConfirmCheckbox);
}

final class RegisterLoading extends RegisterState {
  final bool isLoading;
  RegisterLoading(this.isLoading);
}

final class RegisterSucess extends RegisterState {
  final RegisterModel registerData;
  RegisterSucess(this.registerData);
}

final class RegisterFailure extends RegisterState {
  final String error;
  RegisterFailure(this.error);
}

final class OtpVerifySucess extends RegisterState {
  final GenerateOtpModel generateOtpModel;
  OtpVerifySucess(this.generateOtpModel);
}

final class OtpVerifyFailure extends RegisterState {
  final String error;
  OtpVerifyFailure(this.error);
}

final class GenerateOtp extends RegisterState {}

final class GenerateGotOtp extends RegisterState {}

final class GenerateOtpSucess extends RegisterState {
  final GenerateOtpModel generateOtpModel;
  GenerateOtpSucess(this.generateOtpModel);
}

final class GenerateOtpFailure extends RegisterState {
  final String error;

  GenerateOtpFailure(this.error);
}

final class SaveNewPasswordSucess extends RegisterState {
  final dynamic data;
  SaveNewPasswordSucess(this.data);
}

final class SaveNewPasswordFailure extends RegisterState {
  final String error;
  SaveNewPasswordFailure(this.error);
}

final class GetLocationState extends RegisterState {
  final Position position;
  GetLocationState(this.position);
}
