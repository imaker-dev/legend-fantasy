import 'package:fantasy_app/Model/upcoming_match_model.dart';

class JoinedMatchModel {
  List<MatchData>? data;
  int? status;
  String? message;

  JoinedMatchModel({this.data, this.status, this.message});

  JoinedMatchModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <MatchData>[];
      json['data'].forEach((v) {
        data!.add(MatchData.fromJson(v));
      });
    }
    status = json['status'];
    message = json['message'];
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

class MatchData {
  String? sId;
  String? contestId;
  String? userId;
  int? joinedContestsCount;
  int? joinedTeamsCount;
  dynamic totalAmountWin;
  UpcomingMatchData? matchDetails;

  MatchData({this.sId,
    this.contestId,
    this.userId,
    this.joinedContestsCount,
    this.joinedTeamsCount,
    this.matchDetails});

  MatchData.fromJson(Map<String, dynamic> json) {
    sId =json.containsKey('_id') ?json['_id']:'';
    contestId =json.containsKey('contestId') ? json['contestId']:'';
    userId =json.containsKey('userId') ? json['userId']:'';
    joinedContestsCount =json.containsKey('joinedContestsCount')? json['joinedContestsCount']:0;
    joinedTeamsCount =json.containsKey('joinedTeamsCount')? json['joinedTeamsCount']:0;
    totalAmountWin =json.containsKey('totalAmountWin') && json['totalAmountWin'] != null? json['totalAmountWin']:0;
    matchDetails = json['matchDetails'] != null
        ? UpcomingMatchData.fromJson(json['matchDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['contestId'] = contestId;
    data['userId'] = userId;
    data['joinedContestsCount'] = joinedContestsCount;
    data['joinedTeamsCount'] = joinedTeamsCount;
    data['totalAmountWin'] = totalAmountWin;
    if (matchDetails != null) {
      data['matchDetails'] = matchDetails!.toJson();
    }
    return data;
  }
}





