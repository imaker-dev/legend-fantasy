import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/common_model.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/private_contest_prizepool_model.dart';
import 'package:fantasy_app/Model/subscribe_contest_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class ContestListRepo {
  String? token;
  String? userId;
  //get contest list and filter api calling
  Future<ContestModel> getContestApi(
      String matchId, Map<String, dynamic> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.contestList + matchId,
        formData,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ContestModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ContestModel(message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      // print(e.toString());print('rttoto');
      return ContestModel(message: e.toString(), status: 404);
    }
  }

  //contest detail get api calling
  Future<ContestModel> getContestByIdApi(String contestId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.contestById + contestId,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ContestModel(
            status: jsonResponse['status'],
            message: jsonResponse['message'],
            data: [
              ContestTypeData(
                  contestType: '',
                  data: [ContestData.fromJson(jsonResponse['data'])])
            ]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return ContestModel(message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return ContestModel(message: e.toString(), status: 404);
    }
  }

  //list of joined contest get api calling
  Future<MySubscribeContestModel> getJoinedContestList(String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.joinedContestList + matchId,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return MySubscribeContestModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return MySubscribeContestModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return MySubscribeContestModel(message: e.toString(), status: 404);
    }
  }

  //privateContestPricePool api calling
  Future<PrivateContestPrizePoolModel> privateContestPricePool(
      Map<String, dynamic> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.privateContestPrizePool,
        formData,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess2 ||
          response.statusCode == ApiConstant.sucess1) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return PrivateContestPrizePoolModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return PrivateContestPrizePoolModel.fromJson(errorResponse);
      }
    } catch (e) {
      return PrivateContestPrizePoolModel(
          message: StringConstant.internalServerError, status: 404);
    }
  }

  //create contest api calling
  Future<ContestModel> createPrivateContest(
      Map<String, dynamic> formData) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        ApiConstant.createPrivateContest,
        formData,
        headers,
      );
      if (response.statusCode == ApiConstant.sucess2 ||
          response.statusCode == ApiConstant.sucess1) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return ContestModel(message: '', status: 200, data: [
          ContestTypeData(
              contestType: '',
              data: [ContestData.fromJson(jsonResponse['data'])])
        ]);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        return ContestModel(message: errorResponse['message'], status: 404);
      }
    } catch (e) {
      return ContestModel(
          message: StringConstant.internalServerError, status: 404);
    }
  }

  //get data of created contest
  Future<ContestModel> privateContestFetch(
      String contestCode, String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        '${ApiConstant.privateContestList}$contestCode/$matchId',
        headers,
      );
      if (response.statusCode == ApiConstant.sucess2 ||
          response.statusCode == ApiConstant.sucess1) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        if (jsonResponse['status'] == ApiConstant.sucess2 ||
            jsonResponse['status'] == ApiConstant.sucess1) {
          return ContestModel(
              message: jsonResponse['message'],
              status: jsonResponse['status'],
              data: [
                ContestTypeData(
                    contestType: '',
                    data: [ContestData.fromJson(jsonResponse['data'])])
              ]);
        } else {
          return ContestModel(
              message: jsonResponse['message'], status: jsonResponse['status']);
        }
      } else {
        Map<String, String> errorResponse = json.decode(response.body);
        return ContestModel(
          message: errorResponse['message'],
          status: 404,
        );
      }
    } catch (e) {
      return ContestModel(message: '', status: 404);
    }
  }

  //get notification for contest challenge api
  Future<CommonModel> userNotifyContestChallenge(
      String contestCode, String userId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().postRequest(
        '${ApiConstant.userChallengeNotify}$userId/$contestCode',
        {},
        headers,
      );
      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['status'], '', '', '');
      } else {
        return CommonModel(404, 'error', '', '');
      }
    } catch (e) {
      return CommonModel(404, 'error', '', '');
    }
  }

  Future<CommonModel> userNotifyContestGroupChallenge(
      String contestCode, String groupChatId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        '${ApiConstant.notifyGroupChallengeContest}$groupChatId/$contestCode',
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        // if (kDebugMode) {
        //   print(jsonResponse.toString());
        // }
        return CommonModel(jsonResponse['status'], '', '', '');
      } else {
        return CommonModel(404, 'error', '', '');
      }
    } catch (e) {
      return CommonModel(404, 'error', '', '');
    }
  }

  Future<CommonModel> calculateDiscountBonus(String contestId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');

      final response = await ApiServices().getRequest(
        ApiConstant.calculateContestDiscount + contestId,
        headers,
      );

      if (response.statusCode == ApiConstant.sucess1 ||
          response.statusCode == ApiConstant.sucess2) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommonModel(jsonResponse['status'], '', '',
            jsonResponse['applicableBonus'].toString());
      } else {
        return CommonModel(200, 'error', '', '0');
      }
    } catch (e) {
      return CommonModel(200, 'error', '', '0');
    }
  }

  //Match detail get api calling
  Future<UpcomingMatchData> getMatchDetailsByIdApi(String matchId) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.getMatchDetailsById + matchId,
        headers,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return UpcomingMatchData.fromJson(jsonResponse['data']);
      } else {
        return UpcomingMatchData();
      }
    } catch (e) {
      return UpcomingMatchData();
    }
  }
}
