import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:flutter/material.dart';

class UpcomingMatchModel {
  List<UpcomingMatchData>? data;
  int? status;
  int? total;

  UpcomingMatchModel({this.data, this.status, this.total});

  UpcomingMatchModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json.containsKey('data')) {
      data = <UpcomingMatchData>[];
      json['data'].forEach((v) {
        data?.add(UpcomingMatchData.fromJson(v));
      });
    }
    status = json.containsKey('status') ? json['status'] : 0;
    total = json.containsKey('total') ? json['total'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['total'] = total;
    return data;
  }
}

class UpcomingMatchData {
  String? sId;
  String? matchId;
  int? sportId;
  String? seriesId;
  String? seriesName;
  String? matchDesc;
  String? matchFormat;
  String? startDate;
  String? endDate;
  String? state;
  String? status;
  Team1? team1;
  Team1? team2;
  VenueInfo? venueInfo;
  String? seriesStartDt;
  String? seriesEndDt;
  String? isTimeAnnounced;
  String? stateTitle;
  String? matchType;
  String? timestamp;
  int? iV;
  String? createdAt;
  String? updatedAt;
  bool? complete;
  bool? dayNight;
  bool? domestic;
  String? matchCompleteTimestamp;
  String? matchStartTimestamp;
  Result? result;
  RevisedTarget? revisedTarget;
  TossResults? tossResults;
  String? team1Image;
  String? team2Image;
  bool? lineUpExist;
  bool? toBeNotifiedMatch;
  bool? toBeNotifiedSeries;
  dynamic largestTotalWinningAmount;
  int? joinedTeamsCounts;
  int? joinedContestCounts;

  UpcomingMatchData(
      {this.sId,
      this.matchId,
      this.sportId,
      this.seriesId,
      this.seriesName,
      this.matchDesc,
      this.matchFormat,
      this.startDate,
      this.endDate,
      this.state,
      this.status,
      this.team1,
      this.team2,
      this.venueInfo,
      this.seriesStartDt,
      this.seriesEndDt,
      this.isTimeAnnounced,
      this.stateTitle,
      this.matchType,
      this.timestamp,
      this.iV,
      this.createdAt,
      this.updatedAt,
      this.complete,
      this.dayNight,
      this.domestic,
      this.matchCompleteTimestamp,
      this.matchStartTimestamp,
      this.result,
      this.revisedTarget,
      this.tossResults,
      this.team1Image,
      this.team2Image,
      this.lineUpExist,
      this.toBeNotifiedMatch,
      this.toBeNotifiedSeries,
      this.largestTotalWinningAmount,
      this.joinedTeamsCounts,
      this.joinedContestCounts});

  UpcomingMatchData.fromJson(Map<String, dynamic> json) {
    sId = json.containsKey('_id') ? json['_id'] : '';
    matchId = json.containsKey('matchId') ? json['matchId'] : '';
    sportId = json.containsKey('sportId') ? json['sportId'] : 1;
    seriesId = json.containsKey('seriesId') ? json['seriesId'] : '';
    seriesName = json.containsKey('seriesName') ? json['seriesName'] : '';
    matchDesc = json.containsKey('matchDesc') ? json['matchDesc'] : '';
    matchFormat = json.containsKey('matchFormat') ? json['matchFormat'] : '';
    startDate = json.containsKey('matchStartTimestamp') &&
            json['matchStartTimestamp'] != null &&
            json['matchStartTimestamp'].toString().isNotEmpty
        ? json['matchStartTimestamp'].toString()
        : (json.containsKey('startDate') ? json['startDate'] : '0');
    endDate = json.containsKey('endDate') ? json['endDate'] : '';
    state = json.containsKey('state') ? json['state'] : '';
    status = json.containsKey('status') ? json['status'] : '';
    team1 = json.containsKey('team1') ? Team1.fromJson(json['team1']) : Team1();
    team2 = json.containsKey('team2') ? Team1.fromJson(json['team2']) : Team1();
    seriesStartDt =
        json.containsKey('seriesStartDt') ? json['seriesStartDt'] : '';
    seriesEndDt = json.containsKey('seriesEndDt') ? json['seriesEndDt'] : '';
    isTimeAnnounced =
        json.containsKey('isTimeAnnounced') ? json['isTimeAnnounced'] : '';
    stateTitle = json.containsKey('stateTitle') ? json['stateTitle'] : '';
    matchType = json.containsKey('matchType') ? json['matchType'] : '';
    timestamp = json.containsKey('timestamp') ? json['timestamp'] : '';
    iV = json.containsKey('__v') ? json['__v'] : 0;
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    complete = json.containsKey('complete') ? json['complete'] : false;
    dayNight = json.containsKey('dayNight') ? json['dayNight'] : false;
    domestic = json.containsKey('domestic') ? json['domestic'] : false;
    matchCompleteTimestamp = json.containsKey('matchCompleteTimestamp')
        ? json['matchCompleteTimestamp']
        : '';
    matchStartTimestamp = json.containsKey('matchStartTimestamp')
        ? json['matchStartTimestamp']
        : '';
    result =
        json.containsKey('result') ? Result.fromJson(json['result']) : null;
    revisedTarget = json.containsKey('revisedTarget')
        ? RevisedTarget.fromJson(json['revisedTarget'])
        : null;
    tossResults = json.containsKey('tossResults')
        ? TossResults.fromJson(json['tossResults'])
        : null;
    team1Image = json.containsKey('team1Image') ? json['team1Image'] : '';
    team2Image = json.containsKey('team2Image') ? json['team2Image'] : '';
    lineUpExist = json.containsKey('lineUpExist') ? json['lineUpExist'] : false;
    toBeNotifiedMatch = json.containsKey('toBeNotifiedMatch')
        ? json['toBeNotifiedMatch']
        : false;
    toBeNotifiedSeries = json.containsKey('toBeNotifiedSeries')
        ? json['toBeNotifiedSeries']
        : false;
    largestTotalWinningAmount = json.containsKey('largestTotalWinningAmount')
        ? json['largestTotalWinningAmount']
        : '0';
    joinedTeamsCounts =
        json.containsKey('joinedTeamsCounts') ? json['joinedTeamsCounts'] : 0;
    joinedContestCounts = json.containsKey('joinedContestCounts')
        ? json['joinedContestCounts']
        : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['_id'] = sId;
    data['matchId'] = matchId;
    data['sportId'] = sportId;
    data['seriesId'] = seriesId;
    data['seriesName'] = seriesName;
    data['matchDesc'] = matchDesc;
    data['matchFormat'] = matchFormat;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['state'] = state;
    data['status'] = status;
    if (team1 != null) {
      data['team1'] = team1!.toJson();
    }
    if (team2 != null) {
      data['team2'] = team2!.toJson();
    }
    if (venueInfo != null) {
      data['venueInfo'] = venueInfo!.toJson();
    }
    data['seriesStartDt'] = seriesStartDt;
    data['seriesEndDt'] = seriesEndDt;
    data['isTimeAnnounced'] = isTimeAnnounced;
    data['stateTitle'] = stateTitle;
    data['matchType'] = matchType;
    data['timestamp'] = timestamp;
    data['__v'] = iV;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['complete'] = complete;
    data['dayNight'] = dayNight;
    data['domestic'] = domestic;
    data['matchCompleteTimestamp'] = matchCompleteTimestamp;
    data['matchStartTimestamp'] = matchStartTimestamp;
    if (result != null) {
      data['result'] = result!.toJson();
    }
    if (revisedTarget != null) {
      data['revisedTarget'] = revisedTarget!.toJson();
    }
    if (tossResults != null) {
      data['tossResults'] = tossResults!.toJson();
    }
    data['team1Image'] = team1Image;
    data['team2Image'] = team1Image;
    data['lineUpExist'] = lineUpExist;
    data['toBeNotifiedMatch'] = toBeNotifiedMatch;
    data['toBeNotifiedSeries'] = toBeNotifiedSeries;
    data['largestTotalWinningAmount'] = largestTotalWinningAmount;
    data['joinedTeamsCounts'] = joinedTeamsCounts;
    data['joinedContestCounts'] = joinedContestCounts;
    return data;
  }
}

class Team1 {
  dynamic teamId;
  String? teamName;
  String? teamSName;
  int? imageId;
  int? id;
  String? name;
  String? image;
  List<Players>? playerDetails;
  String? shortName;
  Color? teamColor;

  Team1(
      {this.teamId,
      this.teamName,
      this.teamSName,
      this.imageId,
      this.id,
      this.name,
      this.image,
      this.playerDetails,
      this.teamColor,
      this.shortName});

  Team1.fromJson(Map<String, dynamic> json) {
    teamId = json.containsKey('teamId') ? json['teamId'] : '';
    teamName = json.containsKey('teamName') ? json['teamName'] : json['name'];
    teamSName = json.containsKey('teamSName')
        ? json['teamSName'].toString().length > 5
            ? '${json['teamSName'].toString().toUpperCase().substring(0, 4)}..'
            : json['teamSName'].toString().toUpperCase()
        : json['shortName'].toString().toUpperCase();
    imageId = json.containsKey('imageId')
        ? int.tryParse(json['imageId'].toString()) ?? 0
        : 0;
    id = json.containsKey('id') ? json['id'] : 0;
    name = json.containsKey('name') ? json['name'] : '';
    image = json.containsKey('image') ? json['image'] : '';
    teamColor = json.containsKey('colourCode')
        ? Color(
            int.parse(json['colourCode'].toString().replaceAll('#', '0xFF')))
        : teamDefaultColor;
    shortName = json['shortName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamId'] = teamId;
    data['teamName'] = teamName;
    data['teamSName'] = teamSName;
    data['imageId'] = imageId;
    data['id'] = id;
    data['name'] = name;
    data['colourCode'] = teamColor;
    data['shortName'] = shortName;
    return data;
  }
}

class VenueInfo {
  int? id;
  String? ground;
  String? city;
  String? timezone;
  String? latitude;
  String? longitude;

  VenueInfo(
      {this.id,
      this.ground,
      this.city,
      this.timezone,
      this.latitude,
      this.longitude});

  VenueInfo.fromJson(Map<String, dynamic> json) {
    id = json.containsKey('id') ? json['id'] : 0;
    ground = json.containsKey('id') ? json['ground'] : '';
    city = json.containsKey('city') ? json['city'] : ' ';
    timezone = json.containsKey('timezone') ? json['timezone'] : '';
    latitude = json.containsKey('latitude') ? json['latitude'] : '';
    longitude = json.containsKey('longitude') ? json['longitude'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['ground'] = ground;
    data['city'] = city;
    data['timezone'] = timezone;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

class Result {
  String? winningTeam;
  bool? winByRuns;
  bool? winByInnings;

  Result({this.winningTeam, this.winByRuns, this.winByInnings});

  Result.fromJson(Map<String, dynamic> json) {
    winningTeam = json.containsKey('winningTeam') ? json['winningTeam'] : '';
    winByRuns = json.containsKey('winByRuns') ? json['winByRuns'] : false;
    winByInnings =
        json.containsKey('winByInnings') ? json['winByInnings'] : false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['winningTeam'] = winningTeam;
    data['winByRuns'] = winByRuns;
    data['winByInnings'] = winByInnings;
    return data;
  }
}

class RevisedTarget {
  String? reason;

  RevisedTarget({this.reason});

  RevisedTarget.fromJson(Map<String, dynamic> json) {
    reason = json.containsKey('reason') ? json['reason'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reason'] = reason;
    return data;
  }
}

class TossResults {
  String? tossWinnerName;
  String? decision;

  TossResults({this.tossWinnerName, this.decision});

  TossResults.fromJson(Map<String, dynamic> json) {
    tossWinnerName =
        json.containsKey('tossWinnerName') ? json['tossWinnerName'] : '';
    decision = json.containsKey('decision') ? json['decision'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tossWinnerName'] = tossWinnerName;
    data['decision'] = decision;
    return data;
  }
}
