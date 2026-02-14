import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/referal_code_model.dart';
import 'package:fantasy_app/Model/referal_details_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class ReferalRepo{
  String? token;
  //get referal code api calling
  Future<ReferalCodeModel> referalCode() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.referalCode, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return ReferalCodeModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return ReferalCodeModel(message: errorMessage, status: response.statusCode);
    }
  }
  //get referal details api calling
  Future<ReferalDetailsModel> referalDetails() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.referalDetails, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return ReferalDetailsModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return ReferalDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
}