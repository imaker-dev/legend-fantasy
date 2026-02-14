import 'package:fantasy_app/Model/player_model.dart';

class PlayerStatsModel {
  String? message;
  PlayerStatsData? data;
  int? status;

  PlayerStatsModel({this.message, this.data, this.status});

  PlayerStatsModel.fromJson(Map<String, dynamic> json) {
    message =json.containsKey('message')? json['message']:'';
    data = (json.containsKey('data')&&json['data'] != null) ? PlayerStatsData.fromJson(json['data']) : null;
    status = json.containsKey('status')?json['status']:0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    data['status'] = status;
    return data;
  }
}

class PlayerStatsData {
  Players? player;
  dynamic totalPoints;
  int? matchesPlayed;
  String? averagePoints;
  String? selectionPercentage;
  String? teamName;
  List<String>? userTeamNames;
  LastMatches? actualData;
  CalculatePoints? pointsData;

  PlayerStatsData({this.player, this.totalPoints,this.pointsData, this.actualData, this.matchesPlayed, this.averagePoints, this.teamName, this.userTeamNames});

  PlayerStatsData.fromJson(Map<String, dynamic> json) {
    player = (json.containsKey('player') && json['player'] != null)
        ? Players.fromJson(json['player'])
        : (json.containsKey('playerDetails') && json['playerDetails'] != null)
        ? Players.fromJson(json['playerDetails'])
        :Players();
    totalPoints =json.containsKey('totalPoints')? json['totalPoints']:0;
    matchesPlayed =json.containsKey('matchesPlayed')? json['matchesPlayed']:0;
    averagePoints =json.containsKey('averagePoints')? json['averagePoints']:'';
    selectionPercentage =json.containsKey('selectionPercentage')? json['selectionPercentage']:'';
    teamName =json.containsKey('teamName')? json['teamName']:'-';
    actualData=(json.containsKey('actualData') && json['actualData'] != null)? LastMatches.fromJson(json['actualData']):LastMatches();
    pointsData=(json.containsKey('pointsData') && json['pointsData'] != null)? CalculatePoints.fromJson(json['pointsData']):CalculatePoints();
    userTeamNames =json.containsKey('userTeamsNames') ?json['userTeamsNames'].cast<String>():[];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (player != null) {
      data['player'] = player!.toJson();
    }
    data['totalPoints'] = totalPoints;
    data['matchesPlayed'] = matchesPlayed;
    data['averagePoints'] = averagePoints;
    data['selectionPercentage'] = selectionPercentage;
    data['teamName'] = teamName;
    data['actualData'] = actualData;
    data['pointsData'] = pointsData;
    data['userTeamNames'] = userTeamNames;
    return data;
  }
}





