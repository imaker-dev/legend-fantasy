class ReferalCodeModel {
  String? message;
  int? status;
  Data? data;

  ReferalCodeModel({this.message, this.status, this.data});

  ReferalCodeModel.fromJson(Map<String, dynamic> json) {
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
  User? user;
  AccountDetail? accountDetail;

  Data({this.user, this.accountDetail});

  Data.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    accountDetail = json['accountDetail'] != null
        ? AccountDetail.fromJson(json['accountDetail'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    if (accountDetail != null) {
      data['accountDetail'] = accountDetail!.toJson();
    }
    return data;
  }
}

class User {
  String? sId;
  String? fullName;
  String? mobileNumber;
  String? password;
  String? roles;
  int? loginType;
  String? createdAt;
  String? updatedAt;
  String? otp;
  String? referalCode;

  User(
      {this.sId,
        this.fullName,
        this.mobileNumber,
        this.password,
        this.roles,
        this.loginType,
        this.createdAt,
        this.updatedAt,
        this.otp,
        this.referalCode});

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    mobileNumber = json['mobileNumber'];
    password = json['password'];
    roles = json['roles'];
    loginType = json['loginType'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    otp = json['otp'];
    referalCode = json['referalCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['mobileNumber'] = mobileNumber;
    data['password'] = password;
    data['roles'] = roles;
    data['loginType'] = loginType;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['otp'] = otp;
    data['referalCode'] = referalCode;
    return data;
  }
}

class AccountDetail {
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
  dynamic parentReferalAmount;
  dynamic parentRemainingReferal;
  dynamic panStatus;
  String? createdAt;
  String? updatedAt;

  AccountDetail(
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
        this.parentReferalAmount,
        this.parentRemainingReferal,
        this.panStatus,
        this.createdAt,
        this.updatedAt});

  AccountDetail.fromJson(Map<String, dynamic> json) {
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
    parentReferalAmount = json['parentReferalAmount'];
    parentRemainingReferal = json['parentRemainingReferal'];
    panStatus = json['panStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    data['parentReferalAmount'] = parentReferalAmount;
    data['parentRemainingReferal'] = parentRemainingReferal;
    data['panStatus'] = panStatus;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}