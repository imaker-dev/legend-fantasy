import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/guru_team_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class MyTeamRepo {
  String? token;
    //get joined team api calling
  Future<TeamModel> getJoinedTeam(String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.getTeamByMatchId + matchId,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return TeamModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return TeamModel(
            message: errorResponse['message'], status: response.statusCode);
      }
    } catch (e) {
      return TeamModel(message: e.toString(), status: 0);
    }
  }
  //getGuruTeams or expert team api calling
  Future<GuruTeamModel> getGuruTeams(String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.getGuruTeam + matchId,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return GuruTeamModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return GuruTeamModel(
            message: errorResponse['message'], status: response.statusCode);
      }
    } catch (e) {
      return GuruTeamModel(message: e.toString(), status: 0);
    }
  }

  Future<CommonModel> switchTeamInContest(String contestId,String oldUserTeamId,String newUserTeamId,) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        '${ApiConstant.switchTeamInContest}contestId=$contestId&oldUserTeamId=$oldUserTeamId&newUserTeamId=$newUserTeamId',
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['status'],jsonResponse['message'],'','');
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return CommonModel( response.statusCode, errorResponse['message'],'','');
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return CommonModel(0,StringConstant.internalServerError,'','');
    }
  }
}
