import 'dart:convert';
import 'dart:developer';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/forgot_password_model.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Model/vpn_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';
import 'package:fantasy_app/Views/Notification/notification_service.dart';

class LoginRepo {
  String? deviceToken;
  String? token;
//  final NotificationService notificationService = NotificationService();
  Map<String, String> headers = getHeaders('12456');
  String verifyLicenseKey="";
   //login api calling
  Future<LoginModel> fetchData(String number,String otp, dynamic lat, dynamic long) async {
  //  deviceToken=await notificationService.getDeviceToken();
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final response = await ApiServices().postRequest(
      ApiConstant.loginApi,
      {"mobileNumber": number,
        "otp": otp,
        "latitude":lat,
        "longitude": long,
        "fcmToken":""},
      headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
   //google login api calling
  Future<LoginModel> fetchDataGoogle(
      String name, String email, String pic,dynamic lat, dynamic long) async {
   // deviceToken=await notificationService.getDeviceToken();
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final response = await ApiServices().postRequest(
      ApiConstant.loginApiGoogle,
      {
        "fullName": name, "email": email, "photoUrl": pic,
        "latitude":lat,"longitude": long ,"fcmToken":""}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  //apple login api calling
  Future<LoginModel> fetchDataApple(
      String name, String email, String appleId,dynamic lat, dynamic long) async {
  //  deviceToken=await notificationService.getDeviceToken();
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final response = await ApiServices().postRequest(
      ApiConstant.loginApiApple,
      {
        "fullName": name, "email": email, "appleId": appleId,
        "latitude":lat,"longitude": long ,"fcmToken":""}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  //facebook login api calling
  Future<LoginModel> fetchDataFacebook(
      String name, String email, String facebookId,dynamic photoUrl,dynamic lat, dynamic long) async {
   // deviceToken=await notificationService.getDeviceToken();
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final response = await ApiServices().postRequest(
      ApiConstant.loginApiFacebook,
      {
        "fullName": name, "email": email, "facebookId": facebookId,
        "photoUrl": photoUrl, "latitude":lat, "longitude": long ,
        "fcmToken":deviceToken}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  //forget password api calling
  Future<ForgotPasswordModel> forgetPassApi(String emailOrNumber) async {
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final response = await ApiServices().postRequest(
      ApiConstant.forgotPass, {"emailOrNumber": emailOrNumber,}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return ForgotPasswordModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return ForgotPasswordModel(message: errorMessage);
    }
  }

  //api calling vpn detection - but not in use now for future
  Future<VPNModel> vpnDetect(dynamic ipAdd) async {
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final response = await ApiServices().getRequest(
      ApiConstant.vpnDetect+ipAdd , headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return VPNModel.fromJson(jsonResponse);
    } else {
      return VPNModel(status: response.statusCode);
    }
  }

  //login with number only
  Future<LoginModel> sendOtpToNumber(String number,String lat,String long) async {
   // deviceToken=await notificationService.getDeviceToken();
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final referalCode=await AppPreference.getString(StringConstant.referCode)??'';

    final response = await ApiServices().postRequest(
      ApiConstant.sendMobileOtp,
      {
        "mobileNumber": number,
        "referalCode": referalCode,
        "token":"",
        "latitude":lat, "longitude": long ,
      }, headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  Future<LoginModel> teamNameCheck(String text) async {
    // deviceToken=await notificationService.getDeviceToken();
    token = await AppPreference.getString(StringConstant.authToken);
    headers=getHeaders(token ??"");
    final response = await ApiServices().getRequest(
      "${ApiConstant.teamNameExist}$text",
       headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  Future<LoginModel> teamNameSet(String text) async {
    token = await AppPreference.getString(StringConstant.authToken);
    headers=getHeaders(token ??"");
    final response = await ApiServices().getRequest(
      "${ApiConstant.teamNameSet}$text",
      headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  //otp verify api calling
  Future<LoginModel> otpVerify(
      Map<String, dynamic> formData) async {
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
     final response = await ApiServices().postRequest(ApiConstant.otpVerify, formData, headers);
     if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      var errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  //socialLogin
  Future<LoginModel> sendOtpToNumberSocialLogin(String number,String id,String lat,String long) async {
    //deviceToken=await notificationService.getDeviceToken();
    verifyLicenseKey=await AppPreference.getString(StringConstant.licenseKey)??'';
    headers=getHeaders(verifyLicenseKey);
    final referalCode=await AppPreference.getString(StringConstant.referCode)??'';
    final response = await ApiServices().postRequest(
      ApiConstant.sendMobileOtp,
      {
        "mobileNumber": number,
        "referalCode": referalCode,
        "token":"",
        "id": id,
        "latitude":lat, "longitude": long ,
      }, headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
}
