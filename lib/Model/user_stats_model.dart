import 'package:fantasy_app/Model/level_model.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class UserStatsModel {
  String? message;
  int? status;
  UserStatsData? data;

  UserStatsModel({this.message, this.status, this.data});

  UserStatsModel.fromJson(Map<String, dynamic> json) {
    message =json.containsKey('message') ?json['message']:'';
    status = json.containsKey('status') ?json['status']:'';
    data = (json.containsKey('data') && json['data'] != null) ? UserStatsData.fromJson(json['data']) : null;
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

class UserStatsData {
  int? matches;
  int? contest;
  int? lostMatch;
  String? average;
  int? freeContestsCount;
  int? paidContestsCount;
  int? freePrivateContestsCount;
  int? paidPrivateContestsCount;
  int? series;
  int? winRate;
  List<RecentMatches>? recentMatches;
  List<SportData>? perSports;
  UserDetails? userDetails;
  DataLevel? data;

  UserStatsData({this.matches,
    this.contest,
    this.lostMatch,
    this.average,
    this.freeContestsCount,
    this.paidContestsCount,
    this.freePrivateContestsCount,
    this.paidPrivateContestsCount,
    this.series,
    this.winRate,
    this.perSports,
    this.recentMatches,this.userDetails,this.data});

  UserStatsData.fromJson(Map<String, dynamic> json) {
    matches =json.containsKey('matches')? json['matches']:0;
    contest =json.containsKey('contest') ?json['contest']:0;
    lostMatch =json.containsKey('lostMatch') ?json['lostMatch']:0;
    average =json.containsKey('average') ?json['average']:'0';
    freeContestsCount =json.containsKey('freeContestsCount') ?json['freeContestsCount']:0;
    paidContestsCount =json.containsKey('paidContestsCount') ?json['paidContestsCount']:0;
    freePrivateContestsCount =json.containsKey('freePrivateContestsCount') ?json['freePrivateContestsCount']:0;
    paidPrivateContestsCount =json.containsKey('paidPrivateContestsCount') ?json['paidPrivateContestsCount']:0;
    series =json.containsKey('series') ?json['series']:0;
    winRate =json.containsKey('winRate') ?json['winRate']:0;
    if (json.containsKey('recentMatches') && json['recentMatches'] != null) {
      recentMatches = <RecentMatches>[];
      json['recentMatches'].forEach((v) {
        recentMatches!.add(RecentMatches.fromJson(v));
      });
    }
    if(json.containsKey('perSports') && json['perSports'] != null){
      perSports=<SportData>[];
      json['perSports'].forEach((v){
        perSports!.add(SportData.fromJson(v));
      });
    }

    userDetails = (json.containsKey('userDetails')&&json['userDetails'] != null)
        ? UserDetails.fromJson(json['userDetails'])
        : UserDetails();
    data = json['level'] != null ? DataLevel.fromJson(json['level']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matches'] = matches;
    data['contest'] = contest;
    data['lostMatch'] = lostMatch;
    data['average'] = average;
    data['perSports'] = perSports;
    data['freeContestsCount'] = freeContestsCount;
    data['paidContestsCount'] = paidContestsCount;
    data['freePrivateContestsCount'] = freePrivateContestsCount;
    data['paidPrivateContestsCount'] = paidPrivateContestsCount;
    data['series'] = series;
    data['winRate'] = winRate;
    data['userDetails'] = userDetails;
    if (recentMatches != null) {
      data['recentMatches'] =
          recentMatches!.map((v) => v.toJson()).toList();
    }
    if (this.data != null) {
      data['level'] = this.data!.toJson();
    }
    return data;
  }
}

class PerSports {
  String? sId;
  String? sportsType;
  int? rank;
  String? imageLink;
  String? name;
  bool? isActive;
  int? iV;
  String? skillScore;

  PerSports(
      {this.sId,
        this.sportsType,
        this.rank,
        this.imageLink,
        this.name,
        this.isActive,
        this.iV,
        this.skillScore});

  PerSports.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    sportsType = json['sportsType'];
    rank = json['rank'];
    imageLink = json['imageLink'];
    name = json['name'];
    isActive = json['isActive'];
    iV = json['__v'];
    skillScore = json['skillScore'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['sportsType'] = sportsType;
    data['rank'] = rank;
    data['imageLink'] = imageLink;
    data['name'] = name;
    data['isActive'] = isActive;
    data['__v'] = iV;
    data['skillScore'] = skillScore;
    return data;
  }
}

class RecentMatches {
  int? teamCount;
  UpcomingMatchData? matchDetails;
  dynamic maxTeamPoints;
  dynamic percentile;
  TeamData? teamData;

  RecentMatches(
      {this.teamCount, this.matchDetails, this.maxTeamPoints, this.teamData, this.percentile});

  RecentMatches.fromJson(Map<String, dynamic> json) {
    teamCount =json.containsKey('teamCount') ?json['teamCount']:0;
    matchDetails = (json.containsKey('matchDetails') && json['matchDetails'] != null)
        ? UpcomingMatchData.fromJson(json['matchDetails'])
        : null;
    maxTeamPoints =json.containsKey('maxTeamPoints') ?json['maxTeamPoints'].toString():'0';
    percentile =json.containsKey('percentile') ?json['percentile']:'0';
    teamData =
    (json.containsKey('maxTeam')&&json['maxTeam'] != null) ? TeamData.fromJson(json['maxTeam']) : TeamData();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamCount'] = teamCount;
    if (matchDetails != null) {
      data['matchDetails'] = matchDetails!.toJson();
    }
    data['maxTeamPoints'] = maxTeamPoints;
    data['percentile'] = percentile;
    if (teamData != null) {
      data['maxTeam'] = teamData!.toJson();
    }
    return data;
  }
}

class MaxTeam {
  String? userTeamName;
  dynamic totalPoints;

  MaxTeam({this.userTeamName, this.totalPoints});

  MaxTeam.fromJson(Map<String, dynamic> json) {
    userTeamName =json.containsKey('userTeamName')? json['userTeamName']:'';
    totalPoints =json.containsKey('totalPoints') ?  json['totalPoints'].toString():'0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userTeamName'] = userTeamName;
    data['totalPoints'] = totalPoints;
    return data;
  }
}
