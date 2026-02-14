import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class CommanRepo{
  String? token;
  //get webView urls api calling
  Future<Map<String,dynamic>> getUrls() async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.dynamicUrls , headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse;
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return errorResponse;
      }
    } catch (e) {
      return {};
    }
  }
   //get all sports api calling
  Future<SportModel> getSportView() async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.sportView, headers);

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return SportModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return SportModel(message: errorMessage,status: 404);
      }
    } catch (e) {
      return  SportModel(message: StringConstant.internalServerError,status: 404);
    }
  }

  Future<Map<String,dynamic>> verifyMasterPassword(String masterPassword) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          ApiConstant.verifyLicense+masterPassword, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse;
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return errorResponse;
      }
    } catch (e) {
      return {};
    }
  }
}