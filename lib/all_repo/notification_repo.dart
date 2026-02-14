import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/notification_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class NotificationRepo{
  String? token;
  //get notification api calling
  Future<NotificationModel> notificationList() async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          ApiConstant.notificationListApi , headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return NotificationModel.fromJson(jsonResponse);
      } else {
        return NotificationModel(status: response.statusCode);
      }
    }catch(e){
      print(e);
      return NotificationModel(status: 0);
    }
  }
  //get notification read api calling
  Future<NotificationModel> notificationRead(String notificationId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          "${ApiConstant.notificationRead}$notificationId", headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return NotificationModel(status: jsonResponse['status'],message: jsonResponse['message']);
      } else {
        return NotificationModel(status: response.statusCode);
      }
    }catch(e){
      return NotificationModel(status: 0);
    }
  }
  //notification activate api calling
  Future<UserDetailsModel> notificationActiveReminder(Map<String, dynamic> formData) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.saveNotification ,
          formData, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return UserDetailsModel.fromJson(jsonResponse);
      } else {
        return UserDetailsModel(status: response.statusCode);
      }
    }catch(e){
      return UserDetailsModel(status: 0);
    }
  }
}