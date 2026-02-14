import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class MySubscribeContestModel {
  String? message;
  int? status;
  List<Data>? data;
  UpcomingMatchData? upcomingMatchData;

  MySubscribeContestModel({this.message, this.status, this.data});

  MySubscribeContestModel.fromJson(Map<String, dynamic> json) {
    message = json.containsKey('message') ? json['message'] : null;
    status = json.containsKey('status') ? json['status'] : null;
    upcomingMatchData = json.containsKey('matchDetails') ? UpcomingMatchData.fromJson(json['matchDetails']) : UpcomingMatchData();
    if (json.containsKey('data')) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['matchDetails'] = upcomingMatchData;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  ContestData? contest;
  List<TeamData>? userTeams;

  Data({this.contest, this.userTeams});

  Data.fromJson(Map<String, dynamic> json) {
    contest = json.containsKey('contest')
        ? ContestData.fromJson(json['contest'])
        : null;
    if (json.containsKey('userTeams')) {
      userTeams = <TeamData>[];
      json['userTeams'].forEach((v) {
        userTeams!.add(TeamData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (contest != null) {
      data['contest'] = contest!.toJson();
    }
    if (userTeams != null) {
      data['userTeams'] = userTeams!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

