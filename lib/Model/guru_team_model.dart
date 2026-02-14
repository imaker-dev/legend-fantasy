import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Model/team_model.dart';

class GuruTeamModel {
  List<GuruTeamData>? data;
  int? status;
  String? message;

  GuruTeamModel({this.data, this.status, this.message});

  GuruTeamModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json['data'] != null) {
      data = <GuruTeamData>[];
      json['data'].forEach((v) {
        data!.add(GuruTeamData.fromJson(v));
      });
    }
    status = json.containsKey('status') ? json['status'] : 0;
    message = json.containsKey('message') ? json['message'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}

class GuruTeamData {
  String? name;
  List<TeamData>? teams;
  String? profilePhoto;
  dynamic guruPoints;

  GuruTeamData({this.name, this.teams, this.profilePhoto});

  GuruTeamData.fromJson(Map<String, dynamic> json) {
    name = json.containsKey('name') ? json['name'] : '';
    if (json.containsKey('teams') && json['teams'] != null) {
      teams = <TeamData>[];
      json['teams'].forEach((v) {
        teams!.add(TeamData.fromJson(v));
      });
    }
    profilePhoto = json.containsKey('profilePhoto')
        ? json['profilePhoto']
        : ImagePathConstant.networkImage2;
    guruPoints = json.containsKey('guruPoints')
        ? json['guruPoints']
        : '0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    if (teams != null) {
      data['teams'] = teams!.map((v) => v.toJson()).toList();
    }
    data['profilePhoto'] = profilePhoto;
    return data;
  }
}

class ContestPrizes {
  String? contestId;
  dynamic rank;
  String? prize;
  String? userTeamName;

  ContestPrizes({this.contestId, this.rank, this.prize, this.userTeamName});

  ContestPrizes.fromJson(Map<String, dynamic> json) {
    contestId = json.containsKey('contestId') ? json['contestId'] : '';
    rank = json.containsKey('rank') ? json['rank'] : '0';
    prize = json.containsKey('prize') ? json['prize'] : '';
    userTeamName = json.containsKey('userTeamName') ? json['userTeamName'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['contestId'] = contestId;
    data['rank'] = rank;
    data['prize'] = prize;
    data['userTeamName'] = userTeamName;
    return data;
  }
}
