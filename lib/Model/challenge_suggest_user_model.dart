import 'package:fantasy_app/Model/user_details_model.dart';

class ChallengeSuggestUserModel {
  List<UserData>? data;
  int? total;
  String? message;
  int? status;

  ChallengeSuggestUserModel({this.data, this.total, this.message, this.status});

  ChallengeSuggestUserModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json['data'] != null) {
      data = <UserData>[];
      json['data'].forEach((v) {
        data?.add(UserData.fromJson(v));
      });
    }
    total = json.containsKey('total') ? json['total'] : 0;
    message = json.containsKey('message') ? json['message'] : '';
    status = json.containsKey('status') ? json['status'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}


