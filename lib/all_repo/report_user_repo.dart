import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class ReportUserRepo{
  String? token;
  //report user profile api calling
  Future<CommonModel> reportUserProfile(Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.reportUser,formData, headers);
      if(response.statusCode==ApiConstant.sucess1 || response.statusCode==ApiConstant.sucess2){
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['status'], jsonResponse['message'],'','');
      }else{
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(errorResponse['status'], errorMessage,'','');
      }
    }catch(e){
      return CommonModel(404, e.toString(), '', '');
    }
  }
}