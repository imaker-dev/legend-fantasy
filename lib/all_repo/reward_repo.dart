import 'dart:convert';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/reward_coin_history_model.dart';
import 'package:fantasy_app/Model/reward_shop_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class RewardRepo{
  String? userId;
  String? token;
  // api calling reward history
  Future<RewardCoinHistoryModel> getCoinHistory(dynamic page, dynamic limit) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        "${ApiConstant.legendCoinHistory}?page=$page&limit=$limit",
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return RewardCoinHistoryModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return RewardCoinHistoryModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      return RewardCoinHistoryModel(status: 404, message: e.toString());
    }
  }
  // api calling reward shop
  Future<RewardShopModel> rewardAll() async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
       ApiConstant.allRewards,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return RewardShopModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return RewardShopModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      return RewardShopModel(status: 404, message: e.toString());
    }
  }
  // api calling my rewards
  Future<RewardShopModel> myRewards() async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.myRewards,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return RewardShopModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return RewardShopModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      return RewardShopModel(status: 404, message: e.toString());
    }
  }
  // api calling claim rewards
  Future<RewardShopModel> rewardClaim(dynamic productId,dynamic legendCoins) async{
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        "${ApiConstant.claimRewards}?productId=$productId&legendCoins=$legendCoins",
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return RewardShopModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return RewardShopModel(status: response.statusCode, message: errorMessage);
      }
    }catch(e){
      return RewardShopModel(status: 404, message: e.toString());
    }
  }

}