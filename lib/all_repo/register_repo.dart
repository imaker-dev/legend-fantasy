import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/generate_otp_model.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Model/register_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class RegisterRepo {
  Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  String? token;
  //user registration api calling
  Future<RegisterModel> registerUser(Map<String, dynamic> formData) async {
    final response = await ApiServices()
        .postRequest(ApiConstant.registerApi, formData, headers);
    if (response.statusCode == ApiConstant.sucess1 ||
        response.statusCode == ApiConstant.sucess2) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return RegisterModel.fromJson(jsonResponse);
    } else {
      var errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return RegisterModel(message: errorMessage, status: response.statusCode);
    }
  }
  //otp verify api calling
  Future<GenerateOtpModel> otpVerify(
      Map<String, dynamic> formData) async {
    final response = await ApiServices().postRequest(ApiConstant.otpVerify, formData, headers);
    if (response.statusCode == ApiConstant.sucess1 ||
        response.statusCode == ApiConstant.sucess2) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return GenerateOtpModel.fromJson(jsonResponse);
    } else {
      var errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return GenerateOtpModel(message: errorMessage, status: response.statusCode);
    }
  }
  //get otp api calling
  Future<GenerateOtpModel> generateOtp(String userId) async {
    final response = await ApiServices()
        .getRequest(ApiConstant.generateOtp + userId, headers);
    if (response.statusCode == ApiConstant.sucess1 ||
        response.statusCode == ApiConstant.sucess2) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return GenerateOtpModel.fromJson(jsonResponse);
    } else {
      var errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return GenerateOtpModel(message: errorMessage, status: response.statusCode);
    }
  }
  //save new password api calling
  Future<LoginModel> saveNewPassword(
      Map<String, dynamic> formData) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> header = getHeaders(token ?? '');
    final response = await ApiServices()
        .postRequest(ApiConstant.newPassReset, formData, header);
    if (response.statusCode == ApiConstant.sucess1 ||
        response.statusCode == ApiConstant.sucess2) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel(message: jsonResponse['message'] ?? "Verify Success", status: response.statusCode);
    } else {
      var errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
}
