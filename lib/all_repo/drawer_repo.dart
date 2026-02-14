import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/comments_model.dart';
import 'package:fantasy_app/Model/get_all_ticket_model.dart';
import 'package:fantasy_app/Model/get_ticket_user_model.dart';
import 'package:fantasy_app/Model/level_model.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Model/support_qa_model.dart';
import 'package:fantasy_app/Model/ticket_create_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/Utils/api_services.dart';

class DrawerRepo {
  String? token;
  String? userId;
  String? ticketId;
  //get profile data user api calling
  Future<UserDetailsModel> userData(dynamic userId) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.userProfile + userId!, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
    //update profile picture api calling
  Future<UserDetailsModel> updateProfileImage(String filePath) async {
    token = await AppPreference.getString(StringConstant.authToken);
    userId = await AppPreference.getString(StringConstant.userId);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postMultipart(
        ApiConstant.uploadProfilePhoto + userId!, headers, filePath);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //update user data api calling
  Future<UserDetailsModel> userDataUpdate(
      String? email, String number,
      String? name, String? gender,
      String? dob) async {
    token=await AppPreference.getString(StringConstant.authToken);
    userId=await AppPreference.getString(StringConstant.userId);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().putRequest(
      ApiConstant.updateUserDetails+userId!,
      {
        "email": email,
        "mobileNumber": number,
        "fullName":name,
        "gender": gender ??"",
        "DOB":dob ??""
      }, headers
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    } else{
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //update user number api calling - after social login
  Future<UserDetailsModel> userNumberUpdate(String number,
    ) async {
    token=await AppPreference.getString(StringConstant.authToken);
    userId=await AppPreference.getString(StringConstant.userId);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().putRequest(
      ApiConstant.updateUserDetails+userId!,
      {"mobileNumber": number}, headers,
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    }   else{
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //update user email api calling - manual login
  Future<UserDetailsModel> userEmailUpdate(String email) async {
    token=await AppPreference.getString(StringConstant.authToken);
    userId=await AppPreference.getString(StringConstant.userId);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().putRequest(
      ApiConstant.updateUserDetails+userId!,
      {"email": email}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    }  else{
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //send otp email api calling
  Future<UserDetailsModel> sendEmailOtp(Map<String,dynamic> formData) async {
    token=await AppPreference.getString(StringConstant.authToken);
    userId=await AppPreference.getString(StringConstant.userId);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
        ApiConstant.sendEmailOtp,formData, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    } else{
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
  // verify otp email api calling
  Future<UserDetailsModel> verifyEmailOtp(Map<String,dynamic> formData) async {
    token=await AppPreference.getString(StringConstant.authToken);
    userId=await AppPreference.getString(StringConstant.userId);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
        ApiConstant.verifyEmailOtp,formData, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserDetailsModel.fromJson(jsonResponse);
    } else{
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return UserDetailsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //create or generate query ticket api calling
  Future<TicketCreateModel> createTickets(String queryType,String? commentText,String? image) async {
    token=await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    // final response = await ApiServices().postRequest(
    //   ApiConstant.tickets,
    //   { "queryType":queryType}, headers);
    final Response response;
    if(image==null ||image=="" ||image.isEmpty){
      response = await ApiServices().postRequest(
          ApiConstant.tickets,
          { "queryType":queryType,"commentText":commentText,}, headers);
    } else{
      response = await ApiServices().postMultipart(
          ApiConstant.tickets,
          headers, image , formBody: {"queryType":queryType,"commentText":commentText});
    }

    // if (kDebugMode) {
    //   print("respond ${response.body}");
    //   print("respond ${response.statusCode}");
    // }
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return TicketCreateModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return TicketCreateModel(message: errorMessage, status: response.statusCode);
    }
  }
   //get ticket with id api calling
  Future<GetTicketUserModel> getUserTicket(dynamic ticketId ) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.ticketsWithId + ticketId, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return GetTicketUserModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return GetTicketUserModel(message: errorMessage, status: response.statusCode);
    }
  }
  //send message api calling
  Future<CommentsModel> sendComments(String? commentText,String? image) async {
    token=await AppPreference.getString(StringConstant.authToken);
    ticketId=await AppPreference.getString(StringConstant.ticketId);
    Map<String, String> headers = getHeaders(token ?? '');
    final Response response;
    if(image==null ||image=="" ||image.isEmpty){
       response = await ApiServices().postRequest(
        "${ApiConstant.ticketsWithId+ticketId!}${ApiConstant.ticketCommentsWithId}",
        {"commentText":commentText,}, headers);
    } else{
       response = await ApiServices().postMultipart(
          "${ApiConstant.ticketsWithId+ticketId!}${ApiConstant.ticketCommentsWithId}",
          headers, image , formBody: {"commentText":commentText});
       // if (kDebugMode) {
       //   print("response data ${response.body}");
       //   print("response statusCode ${response.statusCode}");
       // }

    }
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return CommentsModel.fromJson(jsonResponse);
    } else {
      return CommentsModel();
    }
  }
  //get all ticket api calling
  Future<GetAllTicketsModel> getUserAllTicket() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    userId=await AppPreference.getString(StringConstant.userId);
    final response = await ApiServices().getRequest(
      ApiConstant.getUserAllTicket + userId!, headers,);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return GetAllTicketsModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return GetAllTicketsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //get faq support details api calling
  Future<SupportQAModel> faqSupport() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
        ApiConstant. faqsSupport, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return SupportQAModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return SupportQAModel(message: errorMessage, status: response.statusCode);
    }
  }
  //user stats api calling
  Future<UserStatsModel> userStats(dynamic userId,dynamic list) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
      ApiConstant.userStats + userId,
      {"sportId":list,}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return UserStatsModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? StringConstant.internalServerError;
      return UserStatsModel(message: errorMessage, status: response.statusCode);
    }
  }
  //user skill score api calling
  Future<UserStatsModel> userSkillScore(dynamic userId) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
        ApiConstant.userSkillScore+userId, headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return UserStatsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? StringConstant.internalServerError;
        return UserStatsModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      return UserStatsModel(message: '', status: 404);
    }
  }
  //delete account api calling
  Future<LoginModel> deleteAccount(String msg) async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    userId=await AppPreference.getString(StringConstant.userId);
    final response = await ApiServices().postRequest(
      ApiConstant.deleteRequest,
      {"desc":msg}, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LoginModel.fromJson(jsonResponse);
    } else {
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return LoginModel(message: errorMessage, status: response.statusCode);
    }
  }
  Future<LevelModel> levelApi() async {
    token = await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().getRequest(
      ApiConstant.userLevel, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return LevelModel.fromJson(jsonResponse);
    } else {
      return LevelModel(status: response.statusCode);
    }
  }
  // reopenTicket api calling
  Future<CommentsModel> reopenTicket(Map<String,dynamic> formData) async {
    token=await AppPreference.getString(StringConstant.authToken);
    Map<String, String> headers = getHeaders(token ?? '');
    final response = await ApiServices().postRequest(
        ApiConstant.reopenTicket,formData, headers);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> jsonResponse = json.decode(response.body);
      return CommentsModel.fromJson(jsonResponse);
    } else{
      Map<String, dynamic> errorResponse = json.decode(response.body);
      String errorMessage = errorResponse['message'] ?? 'Unknown error';
      return CommentsModel(message: errorMessage, status: response.statusCode);
    }
  }
  Future<CommentsModel> supportRating(dynamic ticketId, dynamic rating) async {
    try{
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      final response = await ApiServices().getRequest(
          "${ApiConstant.supportRating}?ticketId=$ticketId&rating=$rating", headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommentsModel.fromJson(jsonResponse);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommentsModel(message: errorMessage, status: response.statusCode);
      }
    }catch(e){
      // if (kDebugMode) {
      //   print(e);
      // }
      return CommentsModel(message: e.toString(), status: 0);
    }
  }

  Future<CommentsModel> updateAadhaarImage(
      String filePath1, String filePath2,int type) async {
    try {
      token = await AppPreference.getString(StringConstant.authToken);
      Map<String, String> headers = getHeaders(token ?? '');
      Map<String, dynamic> body = {'type':type};
      final response = await ApiServices().postMultipartMultipleFiles(
        apiEndPoint: ApiConstant.manualKycDocs,
        headers: headers,
        frontImagePath: filePath1,
        backImagePath: filePath2,formBody: body
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map<String, dynamic> jsonResponse = json.decode(response.body);
        return CommentsModel(message: jsonResponse['message'],status: response.statusCode);
      } else {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['message'] ?? 'Unknown error';
        return CommentsModel(
            message: errorMessage, status: response.statusCode);
      }
    } catch (e) {
      return CommentsModel(message: e.toString(), status: 0);
    }
  }
}
