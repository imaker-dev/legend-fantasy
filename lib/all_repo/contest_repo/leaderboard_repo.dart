import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/leaderboard_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class LeaderboardRepo{
  String? token;
  //get leaderboard team api calling
  Future<LeaderboardModel> getLeaderBoardTeam(String contestId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.leaderboard + contestId,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return LeaderboardModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return LeaderboardModel(message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return LeaderboardModel(message: e.toString(), status: 404);
    }
  }
  //get leaderboard team api calling
  Future<LeaderboardModel> downloadPdfTeam(String contestId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.teamPdf + contestId,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return LeaderboardModel(status: jsonResponse['status'], message: jsonResponse['message'],
            data: [TeamData.fromJson(jsonResponse['data'])]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return LeaderboardModel(message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return LeaderboardModel(message: e.toString(), status: 404);
    }
  }
}