class ForgotPasswordModel {
  String? message;
  int? status;
  Data? data;

  ForgotPasswordModel({this.message, this.status, this.data});

  ForgotPasswordModel.fromJson(Map<String, dynamic> json) {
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
  String? email;
  String? id;
  int? otp;
  String? token;

  Data({this.email, this.id, this.otp, this.token});

  Data.fromJson(Map<String, dynamic> json) {
    email = json['email'];
    id = json['id'];
    otp = json['otp'];
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['id'] = id;
    data['otp'] = otp;
    data['token'] = token;
    return data;
  }
}
