class GetBalanceModel {
  String? message;
  String? role;
  int? status;
  Data? data;

  GetBalanceModel({this.message,this.role, this.status, this.data});

  GetBalanceModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    role = json['role'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['role'] = role;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? userId;
  dynamic deposit;
  dynamic withdraw;
  int? bonus;
  dynamic balance;
  dynamic panStatus;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.sId,
        this.userId,
        this.deposit,
        this.withdraw,
        this.bonus,
        this.balance,
        this.panStatus,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    deposit = json['deposit'];
    withdraw = json['withdraw'];
    bonus = json['bonus'];
    balance = json['balance'];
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
    data['balance'] = balance;
    data['panStatus'] = panStatus;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
