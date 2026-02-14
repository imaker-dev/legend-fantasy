import 'dart:convert';

import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class SettingsRepo{
  Future<UserDetailsModel> permissionSettings(
      Map<String, dynamic> formData) async {
  final token = await AppPreference.getString(StringConstant.authToken);
   Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(ApiConstant.userSetting, formData, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    } else {
      var errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
}