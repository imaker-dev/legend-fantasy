class RegisterModel {
  String? message;
  int? status;
  dynamic totalLegendCoins;
  Data? data;

  RegisterModel({this.message, this.status,this.totalLegendCoins, this.data});

  RegisterModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    totalLegendCoins = json['totalLegendCoins'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['totalLegendCoins'] = totalLegendCoins;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? fullName;
  String? userName;
  String? email;
  String? mobileNumber;
  String? accessToken;
  String? id;
  bool? aadharVerifyStatus;

  Data(
      {this.fullName,
      this.email,
      this.mobileNumber,
      this.accessToken,
      this.id,this.aadharVerifyStatus});

  Data.fromJson(Map<String, dynamic> json) {
    fullName = json.containsKey('fullName') ?json['fullName']:"" ;
    userName = json.containsKey('username') ?json['username']:"" ;
    email =json.containsKey('email') ? json['email']:"" ;
    mobileNumber = json['mobileNumber'];
    accessToken = json['accessToken'];
    id = json['id'];
    aadharVerifyStatus = json['aadharVerifyStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fullName'] = fullName ?? '';
    data['username'] = userName ?? '';
    data['email'] = email ?? '';
    data['mobileNumber'] = mobileNumber ?? '';
    data['accessToken'] = accessToken ?? '';
    data['id'] = id ?? '';
    data['aadharVerifyStatus'] = aadharVerifyStatus ?? '';
    return data;
  }
}
