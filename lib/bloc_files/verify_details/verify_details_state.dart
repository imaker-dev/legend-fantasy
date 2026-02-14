part of 'verify_details_cubit.dart';

@immutable
sealed class VerifyDetailsState {}

final class VerifyDetailsInitial extends VerifyDetailsState {}
final class VerifyDetailsRadioButtonState extends VerifyDetailsState {
 final String option;
 VerifyDetailsRadioButtonState(this.option);
}
final class AadhaarValidState extends VerifyDetailsState {
 final String aadhaar;
 AadhaarValidState(this.aadhaar);
}
final class AadhaarVerifiedState extends VerifyDetailsState {
 final bool aadhaarVerified;
 AadhaarVerifiedState(this.aadhaarVerified);
}
final class PanCardDateOfBirthSet extends VerifyDetailsState {
 final String dateOfBirth;
 PanCardDateOfBirthSet(this.dateOfBirth);
}

final class VerifyLoadingState extends VerifyDetailsState{}
final class VerifyProcessingState extends VerifyDetailsState{}
final class VerifyApiCallingState extends VerifyDetailsState{}

final class VerifyErrorState extends VerifyDetailsState{
 final String error;
 VerifyErrorState(this.error);
}
final class VerifySucessState extends VerifyDetailsState{
 final VerifyDetailModel verifyDetailModel;
 VerifySucessState(this.verifyDetailModel);
}
final class VerifySucessUploadAadhaarState extends VerifyDetailsState{
 final VerifyDetailModel verifyDetailModel;
 VerifySucessUploadAadhaarState(this.verifyDetailModel);
}
final class VerifyDigitalLockerSucessAadhaarState extends VerifyDetailsState{
 final VerifyDetailModel verifyDetailModel;
 VerifyDigitalLockerSucessAadhaarState(this.verifyDetailModel);
}
final class VerifyDigitalLockerSucessState extends VerifyDetailsState{
 final CommonModel commonModel;
 VerifyDigitalLockerSucessState(this.commonModel);
}
final class VerifySuccessNumberState extends VerifyDetailsState{
 final VerifyDetailModel verifyDetailModel;
 VerifySuccessNumberState(this.verifyDetailModel);
}
final class OTPSubmitState extends VerifyDetailsState{
 final VerifyDetailModel verifyDetailModel;
 OTPSubmitState(this.verifyDetailModel);
}

final class VerifyIFSCBankDetails extends VerifyDetailsState{
 final VerifyDetailModel verifyDetailModel;
 VerifyIFSCBankDetails(this.verifyDetailModel);
}
final class VerificationOptionState extends VerifyDetailsState{
 final VerificationOptionModel verificationOption;
 VerificationOptionState(this.verificationOption);
}