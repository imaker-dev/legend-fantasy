import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/challenge_suggest_user_model.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class ChallengeChatRepo {
  String? userId;
  String? token;

  //Get Chat List Api
  Future<ChallengeJoinedUserModel> getChatList() async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      userId = await AppPreference.getString(StringConstant.userId);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.challengeJoinedUser,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return ChallengeJoinedUserModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeJoinedUserModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return ChallengeJoinedUserModel(status: 404, message: e.toString());
    }
  }
  //Get Chat SuggestUser Api
  Future<ChallengeSuggestUserModel> getChallengeSuggestUserList() async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      userId = await AppPreference.getString(StringConstant.userId);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.challengeSuggestUser,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return ChallengeSuggestUserModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeSuggestUserModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      return ChallengeSuggestUserModel(status: 404, message: e.toString());
    }
  }
  //Send Challenge Chat Request Api
  Future<CommonModel> sendChallengeRequest(String userId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.sendChallengeRequest+userId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Accept Challenge Chat Request Api
  Future<CommonModel> acceptChallengeRequest(String userId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.acceptChallengeRequest+userId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Accept Group Challenge Chat Request Api
  Future<CommonModel> acceptChallengeGroupRequest(String groupId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.acceptChallengeGroupRequest+groupId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Get User Chat History Api
  Future<ChallengeJoinedUserModel> userChallengeChatHistory(String userId,Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.userChatDetails+userId,formData,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ChallengeJoinedUserModel(status: jsonResponse['status'],message: jsonResponse['message'],data: [ChallengeJoinedUser.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeJoinedUserModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      return ChallengeJoinedUserModel(status: 404, message: e.toString());
    }
  }
  //Search use for Direct Chat Api
  Future<ChallengeSuggestUserModel> searchUser(String searchQuery) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.searchUser+searchQuery,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return ChallengeSuggestUserModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeSuggestUserModel(status: errorResponse['status'],message: errorMessage);
      }
    }catch(e){
      return ChallengeSuggestUserModel(status: 404,message: e.toString());
    }
  }
  //Ignore Chat Challenge Request Api
  Future<CommonModel> ignoreChallengeRequest(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.ignoreRequest+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Upload Device Phone Book Contact Api
  Future<ChallengeSuggestUserModel> uploadContact(Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.uploadContact,formData,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return ChallengeSuggestUserModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeSuggestUserModel(status:response.statusCode, message:  errorMessage,);
      }
    }catch(e){
      return ChallengeSuggestUserModel(status:404, message:  e.toString(),);
    }
  }
  //Exit from The Chat Api
  Future<CommonModel> exitChallengeChat(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.exitChat+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        log(jsonResponse.toString());
        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Create Chat Challenge Group Api
  Future<ChallengeJoinedUserModel> createChatGroup(String filePath,Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().postMultipart(
        ApiConstant.createGroupChat,headers,filePath,formBody: formData
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return ChallengeJoinedUserModel(status: jsonResponse['status'],message:  jsonResponse['message'],data:  [ChallengeJoinedUser.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeJoinedUserModel(status:  response.statusCode,message: errorMessage );
      }
    }catch(e){
      return ChallengeJoinedUserModel( status:  404,message:  e.toString() );
    }
  }
  //Edit Chat Challenge Group Api
  Future<ChallengeJoinedUserModel> editChatGroup(String filePath,String chatId,Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().postMultipart(
          ApiConstant.editChallengeChatGroupInfo+chatId,headers,filePath,formBody: formData
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return ChallengeJoinedUserModel(status: jsonResponse['status'],message:  jsonResponse['message'],data:  [ChallengeJoinedUser.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeJoinedUserModel(status:  response.statusCode,message: errorMessage );
      }
    }catch(e){
      return ChallengeJoinedUserModel( status:  404,message:  e.toString() );
    }
  }
  //Mute Notification Chat Api
  Future<CommonModel> muteChallengeChat(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.muteUnMuteChat+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Block User Chat Api
  Future<CommonModel> blockChallengeChatUser(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.blockChallengeChatUser+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //UnBlock User Chat Api
  Future<CommonModel> unBlockChallengeChatUser(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.unBlockChallengeChatUser+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Add Member in Group Chat Api
  Future<ChallengeJoinedUserModel> addGroupMember(String chatId,Map<String,dynamic> formData) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().postRequest(
          ApiConstant.addGroupMember+chatId,formData,headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ChallengeJoinedUserModel(status: jsonResponse['status'],message:  jsonResponse['message'],data:  [ChallengeJoinedUser.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ChallengeJoinedUserModel(status:  response.statusCode,message: errorMessage );
      }
    }catch(e){
      return ChallengeJoinedUserModel( status:  404,message:  e.toString() );
    }
  }
  //Make Group Member Group Admin Api
  Future<CommonModel> makeAGroupAdmin(String userId,String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        '${ApiConstant.makeAGroupAdmin}$chatId/$userId',
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Remove User from the group Api
  Future<CommonModel> removeUserFromTheGroup(String userId,String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        '${ApiConstant.removeUserFromTheGroup}$chatId/$userId',
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //Enable only Admin can Send message Api
  Future<CommonModel> onlyAdminSendChat(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.onlyAdminCanSendMessage+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
  //read challenge chat message  Api
  Future<CommonModel> readChallengeChatMessages(String chatId) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);

      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.challengeReadMessage+chatId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);

        return CommonModel(jsonResponse['status'], jsonResponse['message'], '', '');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(response.statusCode,  errorMessage,'','');
      }
    }catch(e){
      return CommonModel(  404, e.toString(),'','');
    }
  }
}