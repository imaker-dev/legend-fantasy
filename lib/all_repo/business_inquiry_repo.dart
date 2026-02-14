import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class BusinessInquiryRepo {
  String? userId;
  String? token;

  //Send Business Inquiry Api
  Future<CommonModel> sendBusinessInquiry(Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      userId = await AppPreference.getString(StringConstant.userId);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().postRequest(
        ApiConstant.createBusinessInquiry,formData,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return CommonModel(errorResponse['status'], errorResponse['message'], '', '');
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return CommonModel(404, StringConstant.internalServerError, '', '');
    }
  }
}