import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:bloc/bloc.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/app_permissions.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/login_repo.dart';
import 'package:fantasy_app/main.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
part 'login_bloc_state.dart';

class LoginBlocCubit extends Cubit<LoginBlocState> {
  final LoginRepo apiRepository;
  LoginBlocCubit(this.apiRepository) : super(LoginBlocInitial());

  bool passVis = false;
  bool ageCon = false;
  bool isLoading = false;
  // //state management password visible
  // void togglePasswordVisibility() {
  //   passVis = !passVis;
  //   emit(LoginBlocChanged(passVis, ageCon));
  // }
  final bool isScrolledToBottom = false;
  //state management age confirm
  void ageConfirm(bool isConfirmed) {
    isConfirmed = !isConfirmed;
    emit(LoginBlocChanged(isScrolledToBottom, isConfirmed));
  }

  //get notification permission
  // Future<void> notificationPermission() async {
  //   FirebaseMessaging fcm = FirebaseMessaging.instance;
  //   await fcm.requestPermission().then((details) {});
  // }

  Future<void> callLocation() async {
    emit(LoginBlocLocation());
  }

  late Position position;
  bool isOpenAppSettings = false;
  bool isGranted = false;
  bool isFromSettings = false;
  //get location permission
  Future<void> getLocationPermission(BuildContext context) async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      requestServiceEnable();
      // showTopSnackBar(context, "Location services are disabled.", errorToast);
      return;
    }

    LocationPermission permission =
        await AppPermissions().locationPermissionStatus();
    // if (kDebugMode) {
    //   print("Initial permission: $permission");
    // }

    if (permission == LocationPermission.denied) {
      permission = await AppPermissions().requestLocationPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      // Show dialog to redirect user to app settings
      if (Platform.isAndroid) {
        showPermissionDialog(
          context,
          () async {
            await openAppSettings();
          },
          LocalizationService()
              .getString('permissionDenied', StringConstant.permissionDenied),
          LocalizationService().getString('permissionDeniedDetailLocation',
              StringConstant.permissionDeniedDetailLocation),
        );
      } else {
        showBottomSheetLocation(context, () async {
          isFromSettings = true;
          await openAppSettings().then((val) async {
            permission = await AppPermissions().locationPermissionStatus();
            if (permission == LocationPermission.always ||
                permission == LocationPermission.whileInUse) {
              Position positions = await Geolocator.getCurrentPosition(
                locationSettings:
                    const LocationSettings(accuracy: LocationAccuracy.high),
              );

              emit(GetLocationSettingState(positions));
            }
          });
        });
      }
    }

    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      try {
        emit(LoginLoading(true));
        Position positions = await Geolocator.getCurrentPosition(
          locationSettings:
              const LocationSettings(accuracy: LocationAccuracy.high),
        );
        emit(GetLocationState(positions));
        // isFromSettings = false;
      } catch (e) {
        emit(LoginError("Failed to get location: ${e.toString()}"));
      }
    } else {
      //emit(LoginError("Location permission denied."));
    }
    // if (kDebugMode) {
    //   print("Final permission: $permission");
    // }
  }

  getLatLon(BuildContext context) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.whileInUse ||permission == LocationPermission.values) {
      Position positions = await Geolocator.getCurrentPosition(
        locationSettings:
            const LocationSettings(accuracy: LocationAccuracy.high),
      );
      emit(GetLocationSettingState(positions));
      // isFromSettings = true;
      pop(context);
      pop(context);
    }
  }

  Future<void> fetchDataLogin(String number, String otp, dynamic lat,
      dynamic long, BuildContext context) async {
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.fetchData(number, otp, lat, long);

      if (data.status == 200 || data.status == 201) {
        profileCompletePercentage = data.percentage?.percentage.toString();
        AppPreference.setString(StringConstant.profileCompletePercentage,
            data.percentage?.percentage.toString());
        AppPreference.setString(
            StringConstant.balance, data.balance.toString());
        if (data.data?.userName == null || data.data?.userName == "") {
          callNextScreenWithEnd(context, AppRoute.setTeamName,argument: {
            "bonus":data.bonus,
            "isFirstSignupBonus":data.isFirstSignupBonus
          });
        } else {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLoggedIn', true);
          AppPreference.setString(StringConstant.userName, data.data?.userName);
          callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0, "bonus":data.bonus,"isFirstSignupBonus":data.isFirstSignupBonus});
        }
        emit(LoginSuccess(data));
      } else if (data.status == 503) {
        emit(LoginDeActive(data.message ?? StringConstant.internalServerError));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  //get google login api function and manage in various states
  Future<void> fetchLoginGoogle(String name, String email, String photoUrl,
      BuildContext context, dynamic lat, dynamic long) async {
    try {
      emit(LoginLoading(isLoading));
      final data =
          await apiRepository.fetchDataGoogle(name, email, photoUrl, lat, long);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(
            StringConstant.balance, data.balance.toString());
        AppPreference.setString(StringConstant.userId, data.data?.id);
        profileCompletePercentage = data.percentage?.percentage.toString();
        AppPreference.setString(StringConstant.profileCompletePercentage,
            data.percentage?.percentage.toString());
        emit(LoginSocialLoaded(data));
        if (data.data?.mobileNumber == null ||
            data.data?.mobileNumber == "" ||
            data.data!.mobileNumber!.isEmpty) {
          callNextScreen(context, AppRoute.addNumber,
              argument: {'verifyType': '1'});
        } else {
          AppPreference.setString(
              StringConstant.profilePhoto, data.data?.profilePhoto.toString());
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLoggedIn', true);
          callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0, "bonus":data.bonus,
                "isFirstSignupBonus":data.isFirstSignupBonus});
        }
      } else if (data.status == 503) {
        emit(LoginDeActive(data.message ?? StringConstant.internalServerError));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  //get apple login api function and manage in various states
  Future<void> fetchLoginApple(String name, String email, String appleId,
      BuildContext context, dynamic lat, dynamic long) async {
    try {
      emit(LoginLoading(isLoading));
      final data =
          await apiRepository.fetchDataApple(name, email, appleId, lat, long);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(
            StringConstant.balance, data.balance.toString());
        AppPreference.setString(StringConstant.userId, data.data?.id);
        profileCompletePercentage = data.percentage?.percentage.toString();
        AppPreference.setString(StringConstant.profileCompletePercentage,
            data.percentage?.percentage.toString());
        emit(LoginSocialLoaded(data));
        if (data.data?.mobileNumber == null ||
            data.data?.mobileNumber == "" ||
            data.data!.mobileNumber!.isEmpty) {
          callNextScreen(context, AppRoute.addNumber,
              argument: {'verifyType': '1'});
        } else {
          AppPreference.setString(
              StringConstant.profilePhoto, data.data?.profilePhoto.toString());
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLoggedIn', true);
          callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0, "bonus":data.bonus,
                "isFirstSignupBonus":data.isFirstSignupBonus});
        }
      } else if (data.status == 503) {
        emit(LoginDeActive(data.message ?? StringConstant.internalServerError));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  //get facebook login api function and manage in various states
  Future<void> fetchLoginFacebook(String name, String email, String facebookId,
      String photoUrl, dynamic lat, dynamic long, BuildContext context) async {
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.fetchDataFacebook(
          name, email, facebookId, photoUrl, lat, long);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(
            StringConstant.balance, data.balance.toString());
        AppPreference.setString(StringConstant.userId, data.data?.id);
        profileCompletePercentage = data.percentage?.percentage.toString();
        AppPreference.setString(StringConstant.profileCompletePercentage,
            data.percentage?.percentage.toString());
        emit(LoginSocialLoaded(data));
        if (data.data?.mobileNumber == null ||
            data.data?.mobileNumber == "" ||
            data.data!.mobileNumber!.isEmpty) {
          callNextScreen(context, AppRoute.addNumber,
              argument: {'verifyType': '1'});
        } else {
          AppPreference.setString(
              StringConstant.profilePhoto, data.data?.profilePhoto.toString());
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLoggedIn', true);
          callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0, "bonus":data.bonus,
                "isFirstSignupBonus":data.isFirstSignupBonus});
        }
      } else if (data.status == 503) {
        emit(LoginDeActive(data.message ?? StringConstant.internalServerError));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  //login with number only
// send otp to number
  Future<void> sendOTPOnNumber(String number, String lat, String long) async {
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.sendOtpToNumber(number, lat, long);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(StringConstant.mobileNumber, number);
        emit(LoginLoaded(data));
      } else if (data.status == 503) {
        emit(LoginDeActive(data.message ?? StringConstant.internalServerError));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  Future<void> sendOTPOnNumberSocial(
      String number, String lat, String long) async {
    String? userId = await AppPreference.getString(StringConstant.userId);
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.sendOtpToNumberSocialLogin(
          number, userId.toString(), lat, long);
      if (data.status == 200 || data.status == 201) {
        emit(LoginLoaded(data));
      } else if (data.status == 503) {
        emit(LoginDeActive(data.message ?? StringConstant.internalServerError));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  Future<void> teamNameCheck(String text) async {
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.teamNameCheck(text);
      if (data.status == 200 || data.status == 201) {
        emit(LoginLoaded(data));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  Future<void> teamNameSet(String text) async {
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.teamNameSet(text);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(StringConstant.userName, data.data?.userName);
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        emit(LoginSuccess(data));
      } else {
        emit(LoginError(data.message ?? StringConstant.internalServerError));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  //getOtpVerify api function and manage in various states
  Future<void> otpVerifySocial(
    Map<String, dynamic> formData,
    BuildContext context,
  ) async {
    try {
      emit(LoginLoading(isLoading));
      final data = await apiRepository.otpVerify(formData);
      if (data.status == 200 || data.status == 201) {
        AppPreference.setString(
            StringConstant.authToken, data.data?.accessToken);
        AppPreference.setString(
            StringConstant.balance, data.balance.toString());
        if (data.data?.userName == null || data.data?.userName == "") {
          callNextScreenWithEnd(context, AppRoute.setTeamName,argument: {
            "bonus":data.bonus,
            "isFirstSignupBonus":data.isFirstSignupBonus
          });

        } else {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLoggedIn', true);
          AppPreference.setString(StringConstant.userName, data.data?.userName);
          callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
              argument: {'index': 0,
                "bonus":data.bonus,
                "isFirstSignupBonus":data.isFirstSignupBonus});
        }
        emit(LoginSocialLoaded(data));
      } else {
        emit(LoginError(data.message.toString()));
      }
    } catch (e) {
      emit(LoginError(StringConstant.internalServerError));
    }
  }

  void autoFillOtp(String otp) async {
    emit(LoginOtpGet(otp));
  }
}
