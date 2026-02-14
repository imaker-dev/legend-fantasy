import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/player_stats_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class PlayerStatsRepo{
  String? token;
  //get player info api calling
  Future<PlayerStatsModel> getPlayerStats(String playerId,String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        "${ApiConstant.playerStats}$playerId/$matchId", headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return PlayerStatsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return PlayerStatsModel(status: response.statusCode, message: errorMessage);
      }
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
      return PlayerStatsModel(status: 0);
    }
  }
  //get player info team api calling
  Future<PlayerStatsModel> getTeamPlayerStats(String playerId,String teamId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        "${ApiConstant.teamPlayerStats}$playerId/$teamId",headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return PlayerStatsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return PlayerStatsModel(status: response.statusCode, message: errorMessage);
      }
    } catch (e) {
      // if (kDebugMode) {
      //   print(e);
      // }
      return PlayerStatsModel(status: 0);
    }
  }
}