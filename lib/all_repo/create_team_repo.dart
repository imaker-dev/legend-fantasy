import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class CreateTeamRepo {
  String? userId;
  String? token;
  //api calling get player list from the match
  Future<PlayerModel> getMatchPlayers(String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.playerList + matchId, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return PlayerModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return PlayerModel(status: response.statusCode, message: errorMessage);
      }
    } catch (e) {
      return PlayerModel(status: 0);
    }
  }
 //api calling create team
  Future<CommonModel> createTeam(Map<String, dynamic> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      userId = await AppPreference.getString(StringConstant.userId);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices()
          .postRequest(ApiConstant.createTeam + userId!, formData, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        String? balance=await AppPreference.getString(StringConstant.balance);
        return CommonModel(jsonResponse['status'], jsonResponse['message'],
            jsonResponse['data']['_id'],balance);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(errorResponse['status'], errorMessage, '',"");
      }
    } catch (e) {
      return CommonModel(0, "catch Error", '',"");
    }
  }
   //api calling update team
  Future<CommonModel> updateTeam(
      Map<String, dynamic> formData, String teamId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.updateTeamByTeamId + teamId, formData, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['status'], jsonResponse['message'], '',"");
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(errorResponse['status'], errorMessage, '',"");
      }
    } catch (e) {
      return CommonModel(0, "catch Error", '',"");
    }
  }
  // join contest api calling
  Future<CommonModel> joinContest(String contestId, Map<String, dynamic> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          "${ApiConstant.joinContest}$contestId", formData, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['status'], jsonResponse['message'],
            jsonResponse['data'][0]['_id'],jsonResponse['balance'].toString());
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommonModel(errorResponse['status'], errorMessage, '',"");
      }
    } catch (e) {
      return CommonModel(0, e.toString(), '',"");
    }
  }
  //get selected player team api calling
  Future<TeamModel> getSelectedTeamPlayers(String teamId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.getTeamByTeamId + teamId, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return TeamModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return TeamModel(status: response.statusCode, message: errorMessage);
      }
    } catch (e) {
      return TeamModel(status: 0);
    }
  }

  //get selected player team api calling
  Future<TeamPreviewDetailsModel> getTeamDetails(String teamId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          ApiConstant.getTeamDetailsById + teamId, headers);
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return TeamPreviewDetailsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return TeamPreviewDetailsModel(status: response.statusCode, message: errorMessage);
      }
    } catch (e) {
      return TeamPreviewDetailsModel(status: 0);
    }
  }
}
