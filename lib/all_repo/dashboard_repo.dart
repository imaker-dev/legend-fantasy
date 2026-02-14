import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/live_score_model.dart';
import 'package:fantasy_app/Model/score_card_model.dart';
import 'package:fantasy_app/Model/score_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/main.dart';

class LiveScoreRepo{
  String? token;
  //get live score api calling
  Future<LiveScoreModel> liveScoreData() async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.liveScore , headers,);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return LiveScoreModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return LiveScoreModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return LiveScoreModel(message: StringConstant.internalServerError, status: 0);
    }

  }
  //get live score of particular match api calling
  Future<ScoreModel> liveScoreDataMatch(String matchId) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.matchLiveScore+ matchId , headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return ScoreModel.fromJson(jsonResponse);
    } else {
      return ScoreModel();
    }
  }
   //get players score of particular match api calling
  Future<ScoreCardModel> scoreBoardData(String matchId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.scoreBoard+matchId , headers,);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ScoreCardModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ScoreCardModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return ScoreCardModel(message: e.toString(), status: 404);
    }
  }

  Future<void> getNotificationCount() async{
    DrawerRepo drawerRepo=DrawerRepo();
    UserDetailsModel data=await drawerRepo.userData(userId);
    unReadChallenge=data.data?.unreadChallengeCount??0;
    unReadNotification=data.data?.unreadNotificationCount??0;
  }
}