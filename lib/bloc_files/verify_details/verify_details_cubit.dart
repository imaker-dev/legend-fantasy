import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/verification_option_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/all_repo/verify_details_repo.dart';
import 'package:fantasy_app/main.dart';
part 'verify_details_state.dart';

class VerifyDetailsCubit extends Cubit<VerifyDetailsState> {
  VerifyDetailsCubit() : super(VerifyDetailsInitial());
  //update radio button function
  selectOption(String option) {
    emit(VerifyDetailsRadioButtonState(option));
  }
  //aadhaar validation function
  void updateAadhaarNumber(String aadhaarNumber) {
    if (aadhaarNumber.length == 12) {
      emit(AadhaarValidState(aadhaarNumber));
    }
    else {
      //emit(VerifyDetailsInitial());
    }
  }
  //initial state function to get VerifyApiCallingState state
  Future<void> callApi() async{
    emit(VerifyApiCallingState());
  }
  //get getVerifyStatus api function and manage in various states
  Future<void> getVerifyStatus() async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      VerifyDetailModel  data= await verifyDetailsRepo.verifyStatus();
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        AppPreference.setBool(StringConstant.aadharVerifyStatus, data.data?.first.aadharVerifyStatus ??false);
        AppPreference.setString(StringConstant.aadharStatus, data.data?.first.aadharStatus);
        panVerifyStatus=data.data?.first.panVerifyStatus??false;
        fullName=data.data?.first.panName??'';
        userWalletBonus=data.data?.first.bonus;
        await AppPreference.setString(StringConstant.fullName, data.data?.first.panName??'');
        emit(VerifySucessState(data));
      }else{
        emit(VerifyErrorState(StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get uploadAadhaarCard api function and manage in various states
  Future<void> uploadAadhaarCard(String filePath1,String filePath2) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      VerifyDetailModel  data= await verifyDetailsRepo.updateAadhaarImage(filePath1, filePath2);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        aadharVerifyStatus=true;
        AppPreference.setBool(StringConstant.aadharVerifyStatus, data.data?.first.aadharVerifyStatus ??false);
        AppPreference.setString(StringConstant.aadharStatus, data.data?.first.aadharStatus);
        emit(VerifySucessUploadAadhaarState(data));
      }else{
        emit(VerifyErrorState(data.message??StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get verifyAadhaarNumber api function and manage in various states
  Future<void> verifyAadhaarNumber(String aadhaarNumber) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      VerifyDetailModel  data= await verifyDetailsRepo.verifyAadhaarNumber(aadhaarNumber);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        emit(VerifySuccessNumberState(data));
      }else{
        emit(VerifyErrorState(data.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get Digital locker Webview api function and manage in various states
  Future<void> getDigitalLockerWebView() async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      CommonModel  data= await verifyDetailsRepo.getDigitalLockerWebview();
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        emit(VerifyDigitalLockerSucessState(data));
      }else{
        emit(VerifyErrorState(data.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //Verify aadhar with Digital locker  api function and manage in various states
  Future<void> getDigitalLockerVerify(String code) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      VerifyDetailModel  data= await verifyDetailsRepo.getDigitalLockerVerify(code);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        aadharVerifyStatus=data.data?.first.aadharVerifyStatus ??false;
        panVerifyStatus=data.data?.first.panVerifyStatus??false;
        await AppPreference.setString(StringConstant.fullName,data.data?.first.panName??'');
        AppPreference.setBool(StringConstant.aadharVerifyStatus, data.data?.first.aadharVerifyStatus ??false);
        AppPreference.setString(StringConstant.aadharStatus, data.data?.first.aadharStatus);
        emit(VerifyDigitalLockerSucessAadhaarState(data));
      }else{
        emit(VerifyErrorState(data.message ??StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get submitAadhaarOtp api function and manage in various states
  Future<void> submitAadhaarOtp(String refId, String otp) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      VerifyDetailModel  data= await verifyDetailsRepo.submitAadhaarOTPVerify(refId,otp);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        aadharVerifyStatus=true;
        AppPreference.setBool(StringConstant.aadharVerifyStatus, data.data?.first.aadharVerifyStatus ??false);
        emit(OTPSubmitState(data));
      }else{
        emit(VerifyErrorState(StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get uploadPanCardImageWithDetails api function and manage in various states
  Future<void> uploadPanCardImageWithDetails(String filePath,Map<String,String> formData) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      var  data= await verifyDetailsRepo.updatePanCardImageWithDetails(filePath,formData);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        panVerifyStatus=data.data?.first.panVerifyStatus??false;
        if(panVerifyStatus){
          fullName=data.data?.first.panName??'';
          await AppPreference.setString(StringConstant.fullName, data.data?.first.panName??'');
        }
        emit(VerifySucessState(data));
      }else{
        emit(VerifyErrorState(data.message??''));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get uploadBankDetails api function and manage in various states
  Future<void> uploadBankDetails(String filePath,Map<String,String> formData) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      var  data= await verifyDetailsRepo.uploadBankDetails(filePath,formData);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        emit(VerifySucessState(data));
      }else{
        emit(VerifyErrorState(data.message??''));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //get getBankDetailsThroughIFSC api function and manage in various states
  Future<void> getBankDetailsThroughIFSC(String ifscCode,) async{
    try{
      emit(VerifyLoadingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      var  data= await verifyDetailsRepo.getBankDetailIFSC(ifscCode);
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        emit(VerifyIFSCBankDetails(data));
      }else{
        emit(VerifyErrorState(data.message??''));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
  //set dob ui update
  setDateOfBirth(String date) {
    emit(PanCardDateOfBirthSet(date));
  }

  Future<void> getVerificationOption() async{
    try{
      emit(VerifyProcessingState());
      VerifyDetailsRepo verifyDetailsRepo=VerifyDetailsRepo();
      VerificationOptionModel  data= await verifyDetailsRepo.getVerificationOption();
      if(data.status == ApiConstant.sucess1 || data.status == ApiConstant.sucess2){
        emit(VerificationOptionState(data));
      }else{
        emit(VerifyErrorState(StringConstant.internalServerError));
      }
    }catch(e){
      emit(VerifyErrorState(StringConstant.internalServerError));
    }
  }
}