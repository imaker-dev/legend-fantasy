import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class LeaderboardModel {
  String? message;
  int? status;
  List<TeamData>? data;
  UpcomingMatchData? upcomingMatchData;

  LeaderboardModel({this.message, this.status, this.data,this.upcomingMatchData});

  LeaderboardModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    upcomingMatchData = json.containsKey('matchDetails')
        ?UpcomingMatchData.fromJson(json['matchDetails']):UpcomingMatchData();
    if (json['data'] != null) {
      data = <TeamData>[];
      json['data'].forEach((v) {
        data!.add(TeamData.fromJson(v));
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

