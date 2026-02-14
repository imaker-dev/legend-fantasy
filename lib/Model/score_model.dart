
class ScoreModel {
  String? message;
  int? status;
  Data? data;

  ScoreModel({this.message, this.status, this.data});

  ScoreModel.fromJson(Map<String, dynamic> json) {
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
  dynamic matchId;
  dynamic inningsId;
  BatsmanStriker? batsmanStriker;
  BatsmanStriker? batsmanNonStriker;
  BatTeam? batTeam;
  BowlerStriker? bowlerStriker;
  BowlerStriker? bowlerNonStriker;
  dynamic overs;
  dynamic recentOvsStats;
  dynamic target;
  dynamic currentRunRate;
  dynamic requiredRunRate;
  List<InningsScoreList>? inningsScoreList;
  List<OverSummaryList>? overSummaryList;
  String? status;
  String? stateTitle;
  dynamic remRunsToWin;
  MatchHeader? matchHeader;

  Data(
      {this.matchId,
        this.inningsId,
        this.batsmanStriker,
        this.batsmanNonStriker,
        this.batTeam,
        this.bowlerStriker,
        this.bowlerNonStriker,
        this.overs,
        this.recentOvsStats,
        this.target,
        this.currentRunRate,
        this.requiredRunRate,
        this.inningsScoreList,
        this.overSummaryList,
        this.status,
        this.stateTitle,
        this.remRunsToWin,
        this.matchHeader});

  Data.fromJson(Map<String, dynamic> json) {
    matchId = json['matchId'];
    inningsId = json['inningsId'];
    batsmanStriker = json['batsmanStriker'] != null
        ? BatsmanStriker.fromJson(json['batsmanStriker'])
        : null;
    batsmanNonStriker = json['batsmanNonStriker'] != null
        ? BatsmanStriker.fromJson(json['batsmanNonStriker'])
        : null;
    batTeam =
    json['batTeam'] != null ? BatTeam.fromJson(json['batTeam']) : null;
    bowlerStriker = json['bowlerStriker'] != null
        ? BowlerStriker.fromJson(json['bowlerStriker'])
        : null;
    bowlerNonStriker = json['bowlerNonStriker'] != null
        ? BowlerStriker.fromJson(json['bowlerNonStriker'])
        : null;
    overs = json['overs'];
    recentOvsStats = json['recentOvsStats'];
    target = json['target'];
    currentRunRate = json['currentRunRate'];
    requiredRunRate = json['requiredRunRate'];
    if (json['inningsScoreList'] != null) {
      inningsScoreList = <InningsScoreList>[];
      json['inningsScoreList'].forEach((v) {
        inningsScoreList!.add(InningsScoreList.fromJson(v));
      });
    }
    if (json['overSummaryList'] != null) {
      overSummaryList = <OverSummaryList>[];
      json['overSummaryList'].forEach((v) {
        overSummaryList!.add(OverSummaryList.fromJson(v));
      });
    }
    status = json['status'];
    stateTitle = json['stateTitle'];
    remRunsToWin = json['remRunsToWin'];
    matchHeader = json['matchHeader'] != null
        ? MatchHeader.fromJson(json['matchHeader'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matchId'] = matchId;
    data['inningsId'] = inningsId;
    if (batsmanStriker != null) {
      data['batsmanStriker'] = batsmanStriker!.toJson();
    }
    if (batsmanNonStriker != null) {
      data['batsmanNonStriker'] = batsmanNonStriker!.toJson();
    }
    if (batTeam != null) {
      data['batTeam'] = batTeam!.toJson();
    }
    if (bowlerStriker != null) {
      data['bowlerStriker'] = bowlerStriker!.toJson();
    }
    if (bowlerNonStriker != null) {
      data['bowlerNonStriker'] = bowlerNonStriker!.toJson();
    }
    data['overs'] = overs;
    data['recentOvsStats'] = recentOvsStats;
    data['target'] = target;
    data['currentRunRate'] = currentRunRate;
    data['requiredRunRate'] = requiredRunRate;
    if (inningsScoreList != null) {
      data['inningsScoreList'] =
          inningsScoreList!.map((v) => v.toJson()).toList();
    }
    if (overSummaryList != null) {
      data['overSummaryList'] =
          overSummaryList!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['stateTitle'] = stateTitle;
    data['remRunsToWin'] = remRunsToWin;
    if (matchHeader != null) {
      data['matchHeader'] = matchHeader!.toJson();
    }
    return data;
  }
}

class BatsmanStriker {
  dynamic batId;
  String? batName;
  dynamic batRuns;
  dynamic batBalls;

  BatsmanStriker({this.batId, this.batName, this.batRuns, this.batBalls});

  BatsmanStriker.fromJson(Map<String, dynamic> json) {
    batId = json['batId'];
    batName = json['batName'];
    batRuns = json['batRuns'];
    batBalls = json['batBalls'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['batId'] = batId;
    data['batName'] = batName;
    data['batRuns'] = batRuns;
    data['batBalls'] = batBalls;
    return data;
  }
}

class BatTeam {
  dynamic teamId;
  dynamic teamScore;
  dynamic teamWkts;

  BatTeam({this.teamId, this.teamScore, this.teamWkts});

  BatTeam.fromJson(Map<String, dynamic> json) {
    teamId = json['teamId'];
    teamScore = json['teamScore'];
    teamWkts = json['teamWkts'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamId'] = teamId;
    data['teamScore'] = teamScore;
    data['teamWkts'] = teamWkts;
    return data;
  }
}

class BowlerStriker {
  dynamic bowlId;
  String? bowlName;
  dynamic bowlOvs;
  dynamic bowlRuns;
  dynamic bowlWkts;

  BowlerStriker(
      {this.bowlId, this.bowlName, this.bowlOvs, this.bowlRuns, this.bowlWkts});

  BowlerStriker.fromJson(Map<String, dynamic> json) {
    bowlId = json['bowlId'];
    bowlName = json['bowlName'];
    bowlOvs = json['bowlOvs'];
    bowlRuns = json['bowlRuns'];
    bowlWkts = json['bowlWkts'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bowlId'] = bowlId;
    data['bowlName'] = bowlName;
    data['bowlOvs'] = bowlOvs;
    data['bowlRuns'] = bowlRuns;
    data['bowlWkts'] = bowlWkts;
    return data;
  }
}

class InningsScoreList {
  int? inningsId;
  dynamic timeScore;
  dynamic batTeamId;
  String? batTeamName;
  dynamic score;
  dynamic wickets;
  dynamic overs;
  bool? isDeclared;
  bool? isFollowOn;
  dynamic ballNbr;
  String? customStatus;

  InningsScoreList(
      {this.inningsId,
        this.timeScore,
        this.batTeamId,
        this.batTeamName,
        this.score,
        this.wickets,
        this.overs,
        this.isDeclared,
        this.isFollowOn,
        this.ballNbr,
        this.customStatus});

  InningsScoreList.fromJson(Map<String, dynamic> json) {
    inningsId = json['inningsId'];
    timeScore = json['timeScore'];
    batTeamId = json['batTeamId'];
    batTeamName = json['batTeamName'];
    score = json['score'];
    wickets = json['wickets'];
    overs = json['overs'];
    isDeclared = json['isDeclared'];
    isFollowOn = json['isFollowOn'];
    ballNbr = json['ballNbr'];
    customStatus = json['customStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['inningsId'] = inningsId;
    data['timeScore'] = timeScore;
    data['batTeamId'] = batTeamId;
    data['batTeamName'] = batTeamName;
    data['score'] = score;
    data['wickets'] = wickets;
    data['overs'] = overs;
    data['isDeclared'] = isDeclared;
    data['isFollowOn'] = isFollowOn;
    data['ballNbr'] = ballNbr;
    data['customStatus'] = customStatus;
    return data;
  }
}

class OverSummaryList {
  dynamic score;
  dynamic wickets;
  dynamic inningsId;
  dynamic oSummary;
  dynamic runs;
  dynamic batNonStrikerRuns;
  dynamic batStrikerRuns;
  dynamic batStrikerBalls;
  dynamic batNonStrikerBalls;
  List<int>? batStrikerIds;
  List<String>? batStrikerNames;
  List<int>? batNonStrikerIds;
  List<String>? batNonStrikerNames;
  List<int>? bowlIds;
  String? bowlNames;
  dynamic bowlOvers;
  dynamic bowlMaidens;
  dynamic bowlRuns;
  dynamic bowlWickets;
  dynamic timestamp;
  dynamic overNum;
  String? batTeamName;
  String? event;

  OverSummaryList(
      {this.score,
        this.wickets,
        this.inningsId,
        this.oSummary,
        this.runs,
        this.batNonStrikerRuns,
        this.batStrikerRuns,
        this.batStrikerBalls,
        this.batNonStrikerBalls,
        this.batStrikerIds,
        this.batStrikerNames,
        this.batNonStrikerIds,
        this.batNonStrikerNames,
        this.bowlIds,
        this.bowlNames,
        this.bowlOvers,
        this.bowlMaidens,
        this.bowlRuns,
        this.bowlWickets,
        this.timestamp,
        this.overNum,
        this.batTeamName,
        this.event});

  OverSummaryList.fromJson(Map<String, dynamic> json) {
    score = json['score'];
    wickets = json['wickets'];
    inningsId = json['inningsId'];
    oSummary = json['o_summary'];
    runs = json['runs'];
    batNonStrikerRuns = json['batNonStrikerRuns'];
    batStrikerRuns = json['batStrikerRuns'];
    batStrikerBalls = json['batStrikerBalls'];
    batNonStrikerBalls = json['batNonStrikerBalls'];
    batStrikerIds = json.containsKey('batStrikerIds')? json['batStrikerIds'].cast<int>():[];
    batStrikerNames = json.containsKey('batStrikerNames')?json['batStrikerNames'].cast<String>():[];
    batNonStrikerIds = json.containsKey('batNonStrikerIds')?json['batNonStrikerIds'].cast<int>():[];
    batNonStrikerNames =json.containsKey('batNonStrikerNames')? json['batNonStrikerNames'].cast<String>():[];
    bowlIds = json.containsKey('bowlIds')? json['bowlIds'].cast<int>():[];
    bowlNames = json['bowlNames'];
    bowlOvers = json['bowlOvers'];
    bowlMaidens = json['bowlMaidens'];
    bowlRuns = json['bowlRuns'];
    bowlWickets = json['bowlWickets'];
    timestamp = json['timestamp'];
    overNum = json['overNum'];
    batTeamName = json['batTeamName'];
    event = json['event'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['score'] = score;
    data['wickets'] = wickets;
    data['inningsId'] = inningsId;
    data['o_summary'] = oSummary;
    data['runs'] = runs;
    data['batNonStrikerRuns'] = batNonStrikerRuns;
    data['batStrikerRuns'] = batStrikerRuns;
    data['batStrikerBalls'] = batStrikerBalls;
    data['batNonStrikerBalls'] = batNonStrikerBalls;
    data['batStrikerIds'] = batStrikerIds;
    data['batStrikerNames'] = batStrikerNames;
    data['batNonStrikerIds'] = batNonStrikerIds;
    data['batNonStrikerNames'] = batNonStrikerNames;
    data['bowlIds'] = bowlIds;
    data['bowlNames'] = bowlNames;
    data['bowlOvers'] = bowlOvers;
    data['bowlMaidens'] = bowlMaidens;
    data['bowlRuns'] = bowlRuns;
    data['bowlWickets'] = bowlWickets;
    data['timestamp'] = timestamp;
    data['overNum'] = overNum;
    data['batTeamName'] = batTeamName;
    data['event'] = event;
    return data;
  }
}

class MatchHeader {
  dynamic matchId;
  String? matchDescription;
  String? matchFormat;
  String? matchType;
  bool? complete;
  bool? domestic;
  dynamic matchStartTimestamp;
  dynamic matchCompleteTimestamp;
  String? year;
  String? state;
  String? status;
  Team1? team1;
  Team2? team2;
  Result? result;
  RevisedTarget? revisedTarget;
  bool? isMatchNotCovered;
  String? seriesDesc;
  dynamic seriesId;
  String? seriesName;
  String? alertType;
  bool? livestreamEnabled;
  String? winner;
  dynamic minutes;

  MatchHeader(
      {this.matchId,
        this.matchDescription,
        this.matchFormat,
        this.matchType,
        this.complete,
        this.domestic,
        this.matchStartTimestamp,
        this.matchCompleteTimestamp,
        this.year,
        this.state,
        this.status,
        this.team1,
        this.team2,
        this.result,
        this.revisedTarget,
        this.isMatchNotCovered,
        this.seriesDesc,
        this.seriesId,
        this.seriesName,
        this.alertType,
        this.livestreamEnabled,this.winner,this.minutes});

  MatchHeader.fromJson(Map<String, dynamic> json) {
    matchId = json['matchId'];
    matchDescription = json['matchDescription'];
    matchFormat = json['matchFormat'];
    matchType = json['matchType'];
    complete = json['complete'];
    domestic = json['domestic'];
    matchStartTimestamp = json['matchStartTimestamp'];
    matchCompleteTimestamp = json['matchCompleteTimestamp'];
    year = json['year'];
    state = json['state'];
    status = json['status'];
    team1 = json['team1'] != null ? Team1.fromJson(json['team1']) : null;
    team2 = json['team2'] != null ? Team2.fromJson(json['team2']) : null;
    result =
    json['result'] != null ? Result.fromJson(json['result']) : null;
    revisedTarget = json['revisedTarget'] != null
        ? RevisedTarget.fromJson(json['revisedTarget'])
        : null;
    isMatchNotCovered = json['isMatchNotCovered'];
    seriesDesc = json['seriesDesc'];
    seriesId = json['seriesId'];
    seriesName = json['seriesName'];
    alertType = json['alertType'];
    livestreamEnabled = json['livestreamEnabled'];
    winner = json['winner'];
    minutes = json['minutes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matchId'] = matchId;
    data['matchDescription'] = matchDescription;
    data['matchFormat'] = matchFormat;
    data['matchType'] = matchType;
    data['complete'] = complete;
    data['domestic'] = domestic;
    data['matchStartTimestamp'] = matchStartTimestamp;
    data['matchCompleteTimestamp'] = matchCompleteTimestamp;
    data['year'] = year;
    data['state'] = state;
    data['status'] = status;
    if (team1 != null) {
      data['team1'] = team1!.toJson();
    }
    if (team2 != null) {
      data['team2'] = team2!.toJson();
    }
    if (result != null) {
      data['result'] = result!.toJson();
    }
    if (revisedTarget != null) {
      data['revisedTarget'] = revisedTarget!.toJson();
    }
    data['isMatchNotCovered'] = isMatchNotCovered;
    data['seriesDesc'] = seriesDesc;
    data['seriesId'] = seriesId;
    data['seriesName'] = seriesName;
    data['alertType'] = alertType;
    data['livestreamEnabled'] = livestreamEnabled;
    data['winner'] = winner;
    data['minutes'] = minutes;
    return data;
  }
}

class Team1 {
  dynamic id;
  String? name;
  String? shortName;
  dynamic score;
  String? team1Image;
  dynamic total;

  Team1({this.id, this.name, this.shortName,this.score, this.team1Image, this.total});

  Team1.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['shortName'];
    score = json['score'];
    team1Image = json['team1Image'];
    total = json.containsKey('total')?json['total']:'0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['shortName'] = shortName;
    data['score'] = score;
    data['team1Image'] = team1Image;
    data['total'] = total;
    return data;
  }
}

class Team2 {
  dynamic id;
  String? name;
  String? shortName;
  dynamic score;
  String? team2Image;
  dynamic total;

  Team2({this.id, this.name, this.shortName,this.score, this.team2Image, this.total});

  Team2.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['shortName'];
    score = json['score'];
    team2Image = json['team2Image'];
    total = json.containsKey('total')?json['total']:'0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['shortName'] = shortName;
    data['score'] = score;
    data['team2Image'] = team2Image;
    data['total'] = total;
    return data;
  }
}

class Result {
  String? winningTeam;
  String? winByRuns;
  String? winByInnings;

  Result({this.winningTeam, this.winByRuns, this.winByInnings});

  Result.fromJson(Map<String, dynamic> json) {
    winningTeam = json['winningTeam'];
    winByRuns = json['winByRuns'];
    winByInnings = json['winByInnings'];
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
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reason'] = reason;
    return data;
  }
}
