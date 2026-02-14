class GenerateOtpModel {
  String? message;
  int? status;
  Data? data;

  GenerateOtpModel({this.message, this.status, this.data});

  GenerateOtpModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? token;
  int? otp;

  Data({this.id,this.token, this.otp,});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    token = json['token'];
    otp = json['otp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['token'] = token;
    data['otp'] = otp;
    return data;
  }
}
