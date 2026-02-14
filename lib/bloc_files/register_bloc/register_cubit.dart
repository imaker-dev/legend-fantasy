import 'package:bloc/bloc.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/generate_otp_model.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Model/register_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/register_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterRepo registerRepo;
  RegisterCubit(this.registerRepo) : super(RegisterInitial());
  bool ageCon = false;
  // final FirebaseAuth auth = FirebaseAuth.instance;
  //age confirm check function
  void ageConfirm() {
    ageCon = !ageCon;
    emit(RegisterChanged(ageCon));
  }
    bool isLoading = true;
  //get registerData api function and manage in various states
  Future<void> registerData(Map<String, dynamic> formData) async {
    try {
      emit(RegisterLoading(isLoading));
      RegisterModel data = await registerRepo.registerUser(formData);
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        emit(RegisterSucess(data));
      } else {
        emit(RegisterFailure(data.message.toString()));
      }
    } catch (e) {
      emit(RegisterFailure(StringConstant.internalServerError));
    }
  }
  //getOtpVerify api function and manage in various states
  Future<void> getOtpVerify(Map<String, dynamic> formData,BuildContext context) async {
    try {
      emit(RegisterLoading(isLoading));
      final data = await registerRepo.otpVerify(formData);
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        AppPreference.setString(StringConstant.authToken, data.data?.token);
       callNextScreenWithEnd(context, AppRoute.newPasswordViewPage);
        emit(OtpVerifySucess(data));
      } else {
        emit(OtpVerifyFailure(data.message.toString()));
      }
    } catch (e) {
      emit(OtpVerifyFailure(StringConstant.internalServerError));
    }
  }
  //get verifyOtp api function and manage in various states
  // Future<void> verifyOtp(String otp, String number, String transactionId, BuildContext context) async {
  //   try {
  //     if (transactionId.isEmpty) {
  //       showTopSnackBar(context, "Error to get Verification. Please try again.", errorToast);
  //     } else {
  //       if (otp.isEmpty) {
  //         showTopSnackBar(context, "Please enter the OTP", errorToast);
  //       } else {
  //         // Create PhoneAuthCredential using the OTP and transaction ID
  //         PhoneAuthCredential credential = PhoneAuthProvider.credential(
  //           verificationId: transactionId,
  //           smsCode: otp,
  //         );
  //         // Attempt to sign in using the credential
  //         final userCredential = await auth.signInWithCredential(credential);
  //         // If sign-in is successful, proceed with your backend OTP verification
  //         if (userCredential.user != null) {
  //           // FormData to send for backend verification
  //           Map<String, dynamic> formData = {
  //             "mobileNumber": number,
  //           };
  //           await getOtpVerify(formData, context);
  //         } else {
  //           showTopSnackBar(context, "OTP verification failed. Please try again.", errorToast);
  //         }
  //       }
  //     }
  //   } on FirebaseAuthException catch (e) {
  //     // FirebaseAuthException will handle invalid OTP errors
  //     emit(OtpVerifyFailure("Invalid OTP. Please try again."));
  //     // if (kDebugMode) {
  //     //   print('FirebaseAuthException: ${e.message}');
  //     // }
  //     showTopSnackBar(context, "Invalid OTP. Please try again.", errorToast);
  //   } catch (e) {
  //     showTopSnackBar(context, "Something went wrong. Please try again.", errorToast);
  //     // if (kDebugMode) {
  //     //   print('Error: ${e.toString()}');
  //     // }
  //   }
  // }
  //initial state function to get GenerateOtp state
  void genOtp() {
    emit(GenerateOtp());
  }
  //autofill sms otp - future use
  // void listenOtp() async {
  //   await SmsAutoFill().listenForCode();
  //   emit(GenerateGotOtp());
  // }
  //get changeNewPassword api function and manage in various states
  Future<void> changeNewPassword(Map<String, dynamic> formData) async {
    try {
      emit(RegisterLoading(isLoading));
      LoginModel data =
          await registerRepo.saveNewPassword(formData);
      if (data.status == ApiConstant.sucess1 ||
          data.status == ApiConstant.sucess2) {
        emit(SaveNewPasswordSucess(data));
      } else {
        emit(SaveNewPasswordFailure(data.message.toString()));
      }
    } catch (e) {
      emit(SaveNewPasswordFailure(StringConstant.internalServerError));
    }
  }

  Position? position;
  Future<void> getLocationPermission(BuildContext context) async{
    emit(RegisterLoading(isLoading));
   // position=await getLocation(context);
    emit(GetLocationState(position!));
  }
}
