import 'package:fantasy_app/Model/challenge_joined_user_model.dart';

class ReferalDetailsModel {
  String? message;
  int? status;
  Data? data;

  ReferalDetailsModel({this.message, this.status, this.data});

  ReferalDetailsModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<ReferralData>? referralData;
  UserData? userData;

  Data({this.referralData, this.userData});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['referralData'] != null) {
      referralData = <ReferralData>[];
      json['referralData'].forEach((v) {
        referralData!.add(ReferralData.fromJson(v));
      });
    }
    userData = json['userData'] != null
        ? UserData.fromJson(json['userData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (referralData != null) {
      data['referralData'] = referralData!.map((v) => v.toJson()).toList();
    }
    if (userData != null) {
      data['userData'] = userData!.toJson();
    }
    return data;
  }
}

class ReferralData {
  String? sId;
  String? userId;
  dynamic transaction;
  dynamic credited;
  dynamic parentCredit;
  String? referalCode;
  String? referUserId;
  bool? isValid;
  dynamic remainingAmount;
  dynamic parentRemaingAmount;
  bool? isFinished;
  String? createdAt;
  String? updatedAt;
  UserDetails? userDetails;
  AccountDetails? accountDetails;
  ChallengeJoinedUser? chat;

  ReferralData(
      {this.sId,
        this.userId,
        this.transaction,
        this.credited,
        this.parentCredit,
        this.referalCode,
        this.referUserId,
        this.isValid,
        this.remainingAmount,
        this.parentRemaingAmount,
        this.isFinished,
        this.createdAt,
        this.updatedAt,
        this.userDetails,
        this.accountDetails,this.chat});

  ReferralData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    transaction = json['transaction'];
    credited = json['credited'];
    parentCredit = json['parentCredit'];
    referalCode = json['referalCode'];
    referUserId = json['referUserId'];
    isValid = json['isValid'];
    remainingAmount = json['remainingAmount'];
    parentRemaingAmount = json['parentRemaingAmount'];
    isFinished = json['isFinished'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userDetails = json['userDetails'] != null
        ? UserDetails.fromJson(json['userDetails'])
        : null;
    accountDetails = json['accountDetails'] != null
        ? AccountDetails.fromJson(json['accountDetails'])
        : null;
    chat = json['chat'] != null ? ChallengeJoinedUser.fromJson(json['chat']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['transaction'] = transaction;
    data['credited'] = credited;
    data['parentCredit'] = parentCredit;
    data['referalCode'] = referalCode;
    data['referUserId'] = referUserId;
    data['isValid'] = isValid;
    data['remainingAmount'] = remainingAmount;
    data['parentRemaingAmount'] = parentRemaingAmount;
    data['isFinished'] = isFinished;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (userDetails != null) {
      data['userDetails'] = userDetails!.toJson();
    }
    if (accountDetails != null) {
      data['accountDetails'] = accountDetails!.toJson();
    }
    if (chat != null) {
      data['chat'] = chat!.toJson();
    }
    return data;
  }
}

class UserDetails {
  String? fullName;
  String? profilePhoto;

  UserDetails({this.fullName});

  UserDetails.fromJson(Map<String, dynamic> json) {
    fullName = json['userName'];
    profilePhoto = json['profilePhoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userName'] = fullName;
    data['profilePhoto'] = profilePhoto;
    return data;
  }
}

class AccountDetails {
  dynamic referedAmount;
  dynamic remainingReferalAmount;

  AccountDetails({this.referedAmount, this.remainingReferalAmount});

  AccountDetails.fromJson(Map<String, dynamic> json) {
    referedAmount = json['referedAmount'];
    remainingReferalAmount = json['remainingReferalAmount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['referedAmount'] = referedAmount;
    data['remainingReferalAmount'] = remainingReferalAmount;
    return data;
  }
}

class UserData {
  String? sId;
  String? userId;
  dynamic deposit;
  dynamic withdraw;
  dynamic bonus;
  dynamic legendCoins;
  dynamic eligibleWithdraw;
  dynamic balance;
  dynamic referedAmount;
  dynamic referedTime;
  dynamic remainingReferalAmount;
  dynamic totalRefered;
  dynamic panStatus;
  String? createdAt;
  String? updatedAt;
  dynamic parentReferalAmount;
  dynamic parentRemainingReferal;

  UserData(
      {this.sId,
        this.userId,
        this.deposit,
        this.withdraw,
        this.bonus,
        this.legendCoins,
        this.eligibleWithdraw,
        this.balance,
        this.referedAmount,
        this.referedTime,
        this.remainingReferalAmount,
        this.totalRefered,
        this.panStatus,
        this.createdAt,
        this.updatedAt,
        this.parentReferalAmount,
        this.parentRemainingReferal});

  UserData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    deposit = json['deposit'];
    withdraw = json['withdraw'];
    bonus = json['bonus'];
    legendCoins = json['legendCoins'];
    eligibleWithdraw = json['eligibleWithdraw'];
    balance = json['balance'];
    referedAmount = json['referedAmount'];
    referedTime = json['referedTime'];
    remainingReferalAmount = json['remainingReferalAmount'];
    totalRefered = json['totalRefered'];
    panStatus = json['panStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    parentReferalAmount = json['parentReferalAmount'];
    parentRemainingReferal = json['parentRemainingReferal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['deposit'] = deposit;
    data['withdraw'] = withdraw;
    data['bonus'] = bonus;
    data['legendCoins'] = legendCoins;
    data['eligibleWithdraw'] = eligibleWithdraw;
    data['balance'] = balance;
    data['referedAmount'] = referedAmount;
    data['referedTime'] = referedTime;
    data['remainingReferalAmount'] = remainingReferalAmount;
    data['totalRefered'] = totalRefered;
    data['panStatus'] = panStatus;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['parentReferalAmount'] = parentReferalAmount;
    data['parentRemainingReferal'] = parentRemainingReferal;
    return data;
  }
}
