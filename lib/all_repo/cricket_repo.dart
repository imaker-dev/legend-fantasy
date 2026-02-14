import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/banner_model.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class CricketRepo {
  String? token;
  String? userId;
  //upcoming matches api calling according to sports
  Future<UpcomingMatchModel> fetchUpcomingMatches(Map<String,dynamic> formData) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
          ApiConstant.upcomingMatch,
          formData,headers
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return UpcomingMatchModel.fromJson(jsonResponse);
      } else {
        return UpcomingMatchModel(status: response.statusCode);
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return UpcomingMatchModel(status:0);
    }
  }
  //joined upcoming matches api calling
  Future<JoinedMatchModel> fetchJoinedUpcomingMatches(Map<String,dynamic> formData) async {
    try{
      userId=await AppPreference.getString(StringConstant.userId);
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.joinedUpcomingMatch + userId!,formData,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return JoinedMatchModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return JoinedMatchModel(status: response.statusCode,message: errorMessage);
      }
    }catch(e){
      return JoinedMatchModel(status: 404);
    }
  }
  //featured or highlighted upcoming matches api calling
  Future<UpcomingMatchModel> fetchFeaturedUpcomingMatches(Map<String,dynamic> formData) async {
    try{
      userId=await AppPreference.getString(StringConstant.userId);
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.featuredUpcomingMatch,formData,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        var jsonResponse = json.decode(response.body);
        return UpcomingMatchModel.fromJson(jsonResponse);
      } else {
        return UpcomingMatchModel(status: response.statusCode);
      }
    }catch(e){
      return UpcomingMatchModel(status: 404);
    }
  }
  // banners api calling
  Future<BannerModel> banners() async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.banner,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return BannerModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? StringConstant.internalServerError;
        return BannerModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return BannerModel(message: StringConstant.internalServerError, status: 404);
    }
  }
}