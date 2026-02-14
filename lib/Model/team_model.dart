
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart' hide Players;

class TeamModel {
  String? message;
  List<TeamData>? data;
  int? status;

  TeamModel({this.message, this.data, this.status});

  TeamModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <TeamData>[];
      json['data'].forEach((v) {
        data!.add(TeamData.fromJson(v));
      });
    }
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    return data;
  }
}

class TeamData {
  String? sId;
  String? matchId;
  List<String>? contestId;
  String? userId;
  List<Players>? players;
  List<Players>? backups;
  Players? captain;
  Players? viceCaptain;
  String? timestamp;
  String? userTeamName;
  dynamic totalPoints;
  int? rank;
  dynamic prize;
  dynamic guruSelectCount;
  String? guruTeamId;
  String? path;

  List<UserDetails>? userDetails;

  TeamData({
    this.sId,
    this.matchId,
    this.contestId,
    this.userId,
    this.players,
    this.backups,
    this.captain,
    this.viceCaptain,
    this.timestamp,
    this.userTeamName,
    this.totalPoints,
    this.rank,
    this.prize,
    this.guruSelectCount,
    this.guruTeamId,
    this.path,
    this.userDetails
  });

  TeamData.fromJson(Map<String, dynamic> json) {
    sId =json.containsKey('_id')? json['_id']:'';
    matchId =json.containsKey('matchId')? json['matchId']:'';
    if(json['contestId'] != null){
     contestId= List<String>.from(json['contestId'].map((x) => x));
    }
    userId =json.containsKey('userId') ? json['userId']:'';
    if (json['players'] != null) {
      players = <Players>[];
      json['players'].forEach((v) {
        players!.add(Players.fromJson(v));
      });
    }
    if (json.containsKey('backups')&&json['backups'] != null) {
      backups = <Players>[];
      json['backups'].forEach((v) {
        backups!.add(Players.fromJson(v));
      });
    }
    captain =
        json['captain'] != null ? Players.fromJson(json['captain']) : null;
    viceCaptain = json['viceCaptain'] != null
        ? Players.fromJson(json['viceCaptain'])
        : null;
    timestamp =json.containsKey('timestamp')? json['timestamp']:'';
    userTeamName =json.containsKey('userTeamName')? json['userTeamName']:'';
    totalPoints = json.containsKey('totalPoints')? json['totalPoints']:0;
    rank = json.containsKey('rank')?json['rank']:0;
    prize = json.containsKey('prize')?json['prize']:0;
    guruSelectCount = json.containsKey('guruSelectCount')?json['guruSelectCount']:'0';
    guruTeamId = json.containsKey('guruTeamId')?json['guruTeamId']:'';
    path = json.containsKey('path')?json['path']:'';
    if(json.containsKey('userDetails') && json['userDetails'] != null){
      userDetails=<UserDetails>[];
      json['userDetails'].forEach((v){
        userDetails!.add(UserDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['matchId'] = matchId;
    data['contestId'] = contestId;
    data['userId'] = userId;
    if (players != null) {
      data['players'] = players!.map((v) => v.toJson()).toList();
    }
    if (backups != null) {
      data['backups'] = backups!.map((v) => v.toJson()).toList();
    }
    if (captain != null) {
      data['captain'] = captain!.toJson();
    }
    if (viceCaptain != null) {
      data['viceCaptain'] = viceCaptain!.toJson();
    }
    data['timestamp'] = timestamp;
    data['userTeamName'] = userTeamName;
    data['totalPoints'] = totalPoints;
    data['rank'] = rank;
    data['prize'] = prize;
    data['path'] = path;
    data['userDetails'] = userDetails;

    return data;
  }
}

class UserDetails {
  String? fullName;
  String? sId;
  String? profilePhoto;
  String? userAssignedName;

  UserDetails({this.fullName, this.sId, this.profilePhoto, this.userAssignedName});

  UserDetails.fromJson(Map<String, dynamic> json) {
    fullName =json.containsKey('fullName')? json['fullName']:'';
    sId =json.containsKey('_id')? json['_id']:'';
    profilePhoto =json.containsKey('profilePhoto')?  json['profilePhoto']:'';
    userAssignedName = json.containsKey('userAssignedName')?json['userAssignedName']:json['fullName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fullName'] = fullName;
    data['_id'] = sId;
    data['profilePhoto'] = profilePhoto;
    data['userAssignedName'] = userAssignedName;
    return data;
  }
}

class TeamPreviewDetailsModel{
  String? message;
  TeamPreviewDetailsData? data;
  int? status;

  TeamPreviewDetailsModel({this.data, this.status, this.message});

  TeamPreviewDetailsModel.fromJson(Map<String, dynamic> json) {
    data = json.containsKey('data') && json['data'] != null ? TeamPreviewDetailsData.fromJson(json['data']) : TeamPreviewDetailsData();
    status = json.containsKey('status') && json['status'] !=null ?json['status']:0;
    message = json.containsKey('message') && json['message'] !=null ? json['message']:'';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}

class TeamPreviewDetailsData {
  TeamData? team;
  UpcomingMatchData? match;
  String? userName;
  String? fullName;

  TeamPreviewDetailsData({this.team, this.match});

  TeamPreviewDetailsData.fromJson(Map<String, dynamic> json) {
    userName = json.containsKey('userName') && json['userName'] !=null ? json['userName']:'';
    fullName = json.containsKey('fullName') && json['fullName'] !=null ? json['fullName']:'';

    team =json.containsKey('team') && json['team'] != null ? TeamData.fromJson(json['team']) : TeamData();
    match = json.containsKey('match') &&json['match'] != null ? UpcomingMatchData.fromJson(json['match']) : UpcomingMatchData();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (team != null) {
      data['team'] = team?.toJson();
    }
    if (match != null) {
      data['match'] = match?.toJson();
    }
    return data;
  }
}
