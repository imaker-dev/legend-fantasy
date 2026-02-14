class VPNModel {
  String? message;
  int? status;
  Data? data;

  VPNModel({this.message, this.status, this.data});

  VPNModel.fromJson(Map<String, dynamic> json) {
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
  bool? detect;

  Data({this.detect});

  Data.fromJson(Map<String, dynamic> json) {
    detect = json['Detect'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Detect'] = detect;
    return data;
  }
}
