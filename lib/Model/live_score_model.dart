class LiveScoreModel {
  String? message;
  dynamic status;
  List<Data>? data;

  LiveScoreModel({this.message, this.status, this.data});
  LiveScoreModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    } else {
      data = <Data>[];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? matchId;
  int? inningsId;
  BatsmanStriker? batsmanStriker;
  BatsmanStriker? batsmanNonStriker;
  BatTeam? batTeam;
  BowlerStriker? bowlerStriker;
  BowlerStriker? bowlerNonStriker;
  dynamic overs;
  dynamic recentOvsStats;
  dynamic currentRunRate;
  dynamic requiredRunRate;
  List<InningsScoreList>? inningsScoreList;
  TossResults? tossResults;
  dynamic state;
  dynamic customStatus;
  List<OverSummaryList>? overSummaryList;
  dynamic status;
  dynamic stateTitle;
  dynamic remRunsToWin;
  MatchHeader? matchHeader;
  dynamic target;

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
        this.currentRunRate,
        this.requiredRunRate,
        this.inningsScoreList,
        this.tossResults,
        this.state,
        this.customStatus,
        this.overSummaryList,
        this.status,
        this.stateTitle,
        this.remRunsToWin,
        this.matchHeader,
        this.target});

  Data.fromJson(Map<String, dynamic> json) {
    //matchId = json['matchId'];
    //inningsId = json['inningsId'];
    batsmanStriker = json['batsmanStriker'] != null
        ? BatsmanStriker.fromJson(json['batsmanStriker'])
        : null;
    batsmanNonStriker = json['batsmanNonStriker'] != null
        ? BatsmanStriker.fromJson(json['batsmanNonStriker'])
        : null;
    batTeam = json['batTeam'] != null ? BatTeam.fromJson(json['batTeam']) : null;
    bowlerStriker = json['bowlerStriker'] != null
        ? BowlerStriker.fromJson(json['bowlerStriker'])
        : null;
    bowlerNonStriker = json['bowlerNonStriker'] != null
        ? BowlerStriker.fromJson(json['bowlerNonStriker'])
        : null;
    overs = json['overs'];
    recentOvsStats = json['recentOvsStats'];
    currentRunRate = json['currentRunRate'];
    requiredRunRate = json['requiredRunRate'];
    if (json['inningsScoreList'] != null) {
      inningsScoreList = <InningsScoreList>[];
      json['inningsScoreList'].forEach((v) {
        inningsScoreList!.add(InningsScoreList.fromJson(v));
      });
    }
    tossResults = json['tossResults'] != null
        ? TossResults.fromJson(json['tossResults'])
        : null;
    state = json['state'];
    customStatus = json['customStatus'];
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
    target = json['target'];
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
    data['currentRunRate'] = currentRunRate;
    data['requiredRunRate'] = requiredRunRate;
    if (inningsScoreList != null) {
      data['inningsScoreList'] =
          inningsScoreList!.map((v) => v.toJson()).toList();
    }
    if (tossResults != null) {
      data['tossResults'] = tossResults!.toJson();
    }
    data['state'] = state;
    data['customStatus'] = customStatus;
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
    data['target'] = target;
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
  dynamic inningsId;
  dynamic batTeamId;
  String? batTeamName;
  dynamic score;
  dynamic wickets;
  dynamic overs;
  bool? isDeclared;
  bool? isFollowOn;
  dynamic ballNbr;

  InningsScoreList(
      {this.inningsId,
        this.batTeamId,
        this.batTeamName,
        this.score,
        this.wickets,
        this.overs,
        this.isDeclared,
        this.isFollowOn,
        this.ballNbr});

  InningsScoreList.fromJson(Map<String, dynamic> json) {
    inningsId = json['inningsId'];
    batTeamId = json['batTeamId'];
    batTeamName = json['batTeamName'];
    score = json['score'];
    wickets = json['wickets'];
    overs = json['overs'];
    isDeclared = json['isDeclared'];
    isFollowOn = json['isFollowOn'];
    ballNbr = json['ballNbr'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['inningsId'] = inningsId;
    data['batTeamId'] = batTeamId;
    data['batTeamName'] = batTeamName;
    data['score'] = score;
    data['wickets'] = wickets;
    data['overs'] = overs;
    data['isDeclared'] = isDeclared;
    data['isFollowOn'] = isFollowOn;
    data['ballNbr'] = ballNbr;
    return data;
  }
}

class TossResults {
  dynamic tossWinnerId;
  String? tossWinnerName;
  dynamic decision;

  TossResults({this.tossWinnerId, this.tossWinnerName, this.decision});

  TossResults.fromJson(Map<String, dynamic> json) {
    tossWinnerId = json['tossWinnerId'];
    tossWinnerName = json['tossWinnerName'];
    decision = json['decision'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['tossWinnerId'] = tossWinnerId;
    data['tossWinnerName'] = tossWinnerName;
    data['decision'] = decision;
    return data;
  }
}

class OverSummaryList {
  dynamic score;
  dynamic wickets;
  dynamic inningsId;
  dynamic oSummary;
  dynamic runs;
  List<int>? batStrikerIds;
  List<String>? batStrikerNames;
  dynamic batStrikerRuns;
  dynamic batStrikerBalls;
  List<int>? batNonStrikerIds;
  List<String>? batNonStrikerNames;
  dynamic batNonStrikerRuns;
  dynamic batNonStrikerBalls;
  List<int>? bowlIds;
//  List<String>? bowlNames;
  dynamic bowlOvers;
  dynamic bowlMaidens;
  dynamic bowlRuns;
  dynamic bowlWickets;
  dynamic timestamp;
  dynamic overNum;
  String? batTeamName;
  dynamic event;

  OverSummaryList(
      {this.score,
        this.wickets,
        this.inningsId,
        this.oSummary,
        this.runs,
        this.batStrikerIds,
        this.batStrikerNames,
        this.batStrikerRuns,
        this.batStrikerBalls,
        this.batNonStrikerIds,
        this.batNonStrikerNames,
        this.batNonStrikerRuns,
        this.batNonStrikerBalls,
        this.bowlIds,
      //  this.bowlNames,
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
    batStrikerIds =json.containsKey('batStrikerIds') ?json['batStrikerIds'].cast<int>():[];
    batStrikerNames = json.containsKey('batStrikerNames') ?json['batStrikerNames'].cast<String>():[];
    batStrikerRuns = json['batStrikerRuns'];
    batStrikerBalls = json['batStrikerBalls'];
    batNonStrikerIds =json.containsKey('batNonStrikerIds') ? json['batNonStrikerIds'].cast<int>():[];
    batNonStrikerNames =json.containsKey('batNonStrikerNames') ? json['batNonStrikerNames'].cast<String>():[];
    batNonStrikerRuns = json['batNonStrikerRuns'];
    batNonStrikerBalls = json['batNonStrikerBalls'];
    bowlIds =json.containsKey('bowlIds') ? json['bowlIds'].cast<int>():[];
  //  bowlNames = json['bowlNames'].cast<String>();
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
    data['batStrikerIds'] = batStrikerIds;
    data['batStrikerNames'] = batStrikerNames;
    data['batStrikerRuns'] = batStrikerRuns;
    data['batStrikerBalls'] = batStrikerBalls;
    data['batNonStrikerIds'] = batNonStrikerIds;
    data['batNonStrikerNames'] = batNonStrikerNames;
    data['batNonStrikerRuns'] = batNonStrikerRuns;
    data['batNonStrikerBalls'] = batNonStrikerBalls;
    data['bowlIds'] = bowlIds;
   // data['bowlNames'] = bowlNames;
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
  dynamic matchDescription;
  dynamic matchFormat;
  dynamic matchType;
  bool? complete;
  bool? domestic;
  dynamic matchStartTimestamp;
  dynamic matchCompleteTimestamp;
  dynamic year;
  dynamic state;
  dynamic status;
  dynamic stateId;
  Team1? team1;
  Team2? team2;
  Result? result;
  RevisedTarget? revisedTarget;
  bool? isMatchNotCovered;
  dynamic seriesDesc;
  dynamic seriesId;
  dynamic seriesName;
  dynamic alertType;
  bool? livestreamEnabled;
  dynamic responseLastUpdated;
  dynamic event;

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
        this.stateId,
        this.team1,
        this.team2,
        this.result,
        this.revisedTarget,
        this.isMatchNotCovered,
        this.seriesDesc,
        this.seriesId,
        this.seriesName,
        this.alertType,
        this.livestreamEnabled,
        this.responseLastUpdated,
        this.event});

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
    stateId = json['stateId'];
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
    responseLastUpdated = json['responseLastUpdated'];
    event = json['event'];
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
    data['stateId'] = stateId;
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
    data['responseLastUpdated'] = responseLastUpdated;
    data['event'] = event;
    return data;
  }
}

class Team1 {
  dynamic id;
  String? name;
  String? shortName;
  String? team1Image;

  Team1({this.id, this.name, this.shortName, this.team1Image});

  Team1.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['shortName'];
    team1Image = json['team1Image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['shortName'] = shortName;
    data['team1Image'] = team1Image;
    return data;
  }
}

class Team2 {
  dynamic id;
  String? name;
  String? shortName;
  String? team2Image;

  Team2({this.id, this.name, this.shortName, this.team2Image});

  Team2.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    shortName = json['shortName'];
    team2Image = json['team2Image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['shortName'] = shortName;
    data['team2Image'] = team2Image;
    return data;
  }
}

class Result {
  dynamic winningTeam;
//  dynamic? winByRuns;
  //dynamic? winByInnings;

  Result({this.winningTeam,
    //this.winByRuns,
   // this.winByInnings
  });

  Result.fromJson(Map<String, dynamic> json) {
    winningTeam = json['winningTeam'];
   // winByRuns = json['winByRuns'];
   // winByInnings = json['winByInnings'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['winningTeam'] = winningTeam;
   // data['winByRuns'] = winByRuns;
   // data['winByInnings'] = winByInnings;
    return data;
  }
}

class RevisedTarget {
  dynamic reason;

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
