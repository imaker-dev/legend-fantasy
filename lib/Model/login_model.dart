import 'package:fantasy_app/Model/user_details_model.dart';

class LoginModel {
  String? message;
  int? status;
  Data? data;
  dynamic balance;
  dynamic bonus;
  bool? aadharVerifyStatus;
  bool? isFirstSignupBonus;
  bool? panVerifyStatus;
  dynamic totalLegendCoins;
  bool? mobileNumberVerify;
  bool? emailVerify;
  Percentage? percentage;

  LoginModel(
      {this.message,
        this.status,
        this.data,
        this.balance,
        this.bonus,
        this.aadharVerifyStatus,
        this.isFirstSignupBonus,
        this.panVerifyStatus,
        this.totalLegendCoins,
        this.mobileNumberVerify,
        this.emailVerify,this.percentage});

  LoginModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    percentage = json['percentage'] != null ? Percentage.fromJson(json['percentage']) : Percentage();
    balance = json['balance'];
    bonus = json['bonus'];
    aadharVerifyStatus = json['aadharVerifyStatus'];
    isFirstSignupBonus = json['isFirstSignupBonus'];
    panVerifyStatus = json['panVerifyStatus'];
    totalLegendCoins = json['totalLegendCoins'];
    mobileNumberVerify = json['mobileNumberVerify'];
    emailVerify = json['emailVerify'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['balance'] = balance;
    data['bonus'] = bonus;
    data['aadharVerifyStatus'] = aadharVerifyStatus;
    data['isFirstSignupBonus'] = isFirstSignupBonus;
    data['panVerifyStatus'] = panVerifyStatus;
    data['totalLegendCoins'] = totalLegendCoins;
    data['mobileNumberVerify'] = mobileNumberVerify;
    data['emailVerify'] = emailVerify;
    return data;
  }
}

class Data {
  String? fullName;
  String? userName;
  String? email;
  String? accessToken;
  String? mobileNumber;
  String? id;
  String? profilePhoto;
  String? skillScore;
  dynamic otp;
  String? role;
  dynamic userTeamName;

  Data(
      {this.fullName,
        this.userName,
        this.email,
        this.accessToken,
        this.mobileNumber,
        this.id,
        this.profilePhoto,
        this.skillScore,this.otp,this.role,this.userTeamName});

  Data.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    userName = json['userName'];
    email = json['email'];
    accessToken = json['accessToken'];
    mobileNumber = json['mobileNumber'];
    id = json['id'];
    profilePhoto = json['profilePhoto'];
    skillScore = json['skillScore'];
    otp =json.containsKey('otp')? json['otp']:'';
    role =json.containsKey('role')? json['role']:'';
    userTeamName =json.containsKey('userName')? json['userName']:'';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fullName'] = fullName;
    data['userName'] = userName;
    data['email'] = email;
    data['accessToken'] = accessToken;
    data['mobileNumber'] = mobileNumber;
    data['id'] = id;
    data['profilePhoto'] = profilePhoto;
    data['skillScore'] = skillScore;
    data['otp'] = otp;
    data['role'] = role;
    data['userName'] = userTeamName;
    return data;
  }
}
