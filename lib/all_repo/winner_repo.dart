import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/compare_teams_model.dart';
import 'package:fantasy_app/Model/winner_details_model.dart';
import 'package:fantasy_app/Model/winner_model.dart';
import 'package:fantasy_app/Model/winners_compare_details_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';
class WinnerDetailsRepo {
  String? token;
  //winner list api calling
  Future<WinnerModel> winnerDetailsList(dynamic page, dynamic limit, dynamic sportId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
           Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          "${ApiConstant.winner}?page=$page&limit=$limit&sportId=$sportId", headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return WinnerModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return WinnerModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return WinnerModel(message: e.toString(), status: 0);
    }
  }
  //winner detail particular match api calling
  Future<WinnerDetailsModel> winnerDetails(dynamic matchId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          ApiConstant.winnerMatchDetails + matchId, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return WinnerDetailsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return WinnerDetailsModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return WinnerDetailsModel(message: e.toString(), status: 0);
    }
  }
  //winner compare detail profile api calling
  Future<CompareModel> winnerCompareDetails(dynamic compareId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.compareCareerDetailsWithUser + compareId, { "sportId":StringConstant.sportIds,}, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CompareModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CompareModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return CompareModel(message: e.toString(), status: 0);
    }
  }
  //team compare api calling
  Future<CompareTeamsModel> teamCompare(String matchId,String compareId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.compareMaxTeam,
          {"matchId":matchId, "compareUserId":compareId}, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CompareTeamsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CompareTeamsModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return CompareTeamsModel(message: e.toString(), status: 0);
    }
  }
  //selection team compare api calling
  Future<CompareTeamsModel> teamCompareParticular(Map<String, dynamic> formData) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.compareParticularTeam, formData, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CompareTeamsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CompareTeamsModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return CompareTeamsModel(message: e.toString(), status: 0);
    }
  }
}