import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class CompareModel {
  String? message;
  int? status;
  Data? data;

  CompareModel({this.message, this.status, this.data});

  CompareModel.fromJson(Map<String, dynamic> json) {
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
  UserData? userData;
  UserData? compareData;
  Percentage? percentage;
  List<MatchedMatches>? matchedMatches;

  Data({this.userData, this.compareData, this.percentage, this.matchedMatches});

  Data.fromJson(Map<String, dynamic> json) {
    userData =
        json['userData'] != null ? UserData.fromJson(json['userData']) : null;
    compareData = json['compareData'] != null
        ? UserData.fromJson(json['compareData'])
        : null;
    percentage = json['percentage'] != null
        ? Percentage.fromJson(json['percentage'])
        : null;
    if (json['matchedMatches'] != null) {
      matchedMatches = <MatchedMatches>[];
      json['matchedMatches'].forEach((v) {
        matchedMatches!.add(MatchedMatches.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (userData != null) {
      data['userData'] = userData!.toJson();
    }
    if (compareData != null) {
      data['compareData'] = compareData!.toJson();
    }
    if (percentage != null) {
      data['percentage'] = percentage!.toJson();
    }
    if (matchedMatches != null) {
      data['matchedMatches'] = matchedMatches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserData {
  int? matches;
  dynamic freeContestsCount;
  dynamic paidContestsCount;
  int? freePrivateContestsCount;
  int? paidPrivateContestsCount;
  dynamic winRate;
  dynamic lostMatch;
  List<RecentMatches>? recentMatches;
  UserDetails? userDetails;

  UserData(
      {this.matches,
      this.freeContestsCount,
      this.paidContestsCount,
      this.freePrivateContestsCount,
      this.paidPrivateContestsCount,
      this.winRate,
      this.lostMatch,
      this.recentMatches,
      this.userDetails});

  UserData.fromJson(Map<String, dynamic> json) {
    matches = json['matches'];
    freeContestsCount = json['freeContestsCount'];
    paidContestsCount = json['paidContestsCount'];
    freePrivateContestsCount = json.containsKey('freePrivateContestsCount')
        ? json['freePrivateContestsCount']
        : 0;
    paidPrivateContestsCount = json.containsKey('paidPrivateContestsCount')
        ? json['paidPrivateContestsCount']
        : 0;
    winRate = json['winRate'];
    lostMatch = json['lostMatch'];
    if (json['recentMatches'] != null) {
      recentMatches = <RecentMatches>[];
      json['recentMatches'].forEach((v) {
        recentMatches!.add(RecentMatches.fromJson(v));
      });
    }
    userDetails = json['userDetails'] != null
        ? UserDetails.fromJson(json['userDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matches'] = matches;
    data['freeContestsCount'] = freeContestsCount;
    data['paidContestsCount'] = paidContestsCount;
    data['freePrivateContestsCount'] = freePrivateContestsCount;
    data['paidPrivateContestsCount'] = paidPrivateContestsCount;
    data['winRate'] = winRate;
    data['lostMatch'] = lostMatch;
    if (recentMatches != null) {
      data['recentMatches'] = recentMatches!.map((v) => v.toJson()).toList();
    }
    if (userDetails != null) {
      data['userDetails'] = userDetails!.toJson();
    }
    return data;
  }
}

class RecentMatches {
  dynamic teamCount;
  UpcomingMatchData? matchDetails;
  dynamic maxTeamPoints;
  TeamData? maxTeam;

  RecentMatches({
    this.teamCount,
    this.matchDetails,
    this.maxTeamPoints,
    this.maxTeam,
  });

  RecentMatches.fromJson(Map<String, dynamic> json) {
    teamCount = json['teamCount'];
    matchDetails = json['matchDetails'] != null
        ? UpcomingMatchData.fromJson(json['matchDetails'])
        : null;
    maxTeamPoints = json['maxTeamPoints'];
    maxTeam =
        json['maxTeam'] != null ? TeamData.fromJson(json['maxTeam']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamCount'] = teamCount;
    if (matchDetails != null) {
      data['matchDetails'] = matchDetails!.toJson();
    }
    data['maxTeamPoints'] = maxTeamPoints;
    if (maxTeam != null) {
      data['maxTeam'] = maxTeam!.toJson();
    }
    return data;
  }
}

class MatchDetails {
  String? seriesId;
  Team1? team1;
  Team1? team2;

  MatchDetails({this.seriesId, this.team1, this.team2});

  MatchDetails.fromJson(Map<String, dynamic> json) {
    seriesId = json['seriesId'];
    team1 = json['team1'] != null ? Team1.fromJson(json['team1']) : null;
    team2 = json['team2'] != null ? Team1.fromJson(json['team2']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['seriesId'] = seriesId;
    if (team1 != null) {
      data['team1'] = team1!.toJson();
    }
    if (team2 != null) {
      data['team2'] = team2!.toJson();
    }
    return data;
  }
}

class Team1 {
  dynamic teamId;
  String? teamName;
  String? teamSName;
  String? image;

  Team1({this.teamId, this.teamName, this.teamSName, this.image});

  Team1.fromJson(Map<String, dynamic> json) {
    teamId = json['teamId'];
    teamName = json['teamName'];
    teamSName = json.containsKey('teamSName')
        ? json['teamSName'].toString().length > 5
            ? '${json['teamSName'].toString().substring(0, 4)}..'
            : json['teamSName']
        : "";
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamId'] = teamId;
    data['teamName'] = teamName;
    data['teamSName'] = teamSName;
    data['image'] = image;
    return data;
  }
}

class MaxTeam {
  List<Players>? players;
  Captain? captain;
  Players? viceCaptain;
  String? sId;

  MaxTeam({this.players, this.captain, this.viceCaptain, this.sId});

  MaxTeam.fromJson(Map<String, dynamic> json) {
    if (json['players'] != null) {
      players = <Players>[];
      json['players'].forEach((v) {
        players!.add(Players.fromJson(v));
      });
    }
    captain =
        json['captain'] != null ? Captain.fromJson(json['captain']) : null;
    viceCaptain = json['viceCaptain'] != null
        ? Players.fromJson(json['viceCaptain'])
        : null;
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (players != null) {
      data['players'] = players!.map((v) => v.toJson()).toList();
    }
    if (captain != null) {
      data['captain'] = captain!.toJson();
    }
    if (viceCaptain != null) {
      data['viceCaptain'] = viceCaptain!.toJson();
    }
    data['_id'] = sId;
    return data;
  }
}

class Players {
  String? teamId;
  dynamic credits;

  Players({
    this.teamId,
    this.credits,
  });

  Players.fromJson(Map<String, dynamic> json) {
    teamId = json['teamId'];
    credits = json['credits'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamId'] = teamId;
    data['credits'] = credits;
    return data;
  }
}

class Captain {
  String? teamId;
  String? role;
  dynamic credits;

  Captain({
    this.teamId,
    this.role,
    this.credits,
  });

  Captain.fromJson(Map<String, dynamic> json) {
    teamId = json['teamId'];
    role = json['role'];
    credits = json['credits'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamId'] = teamId;
    data['role'] = role;
    data['credits'] = credits;
    return data;
  }
}

class UserDetails {
  String? sId;
  String? fullName;
  String? createdAt;
  String? profilePhoto;
  String? skillScore;
  String? userTeamName;

  UserDetails({
    this.sId,
    this.fullName,
    this.createdAt,
    this.profilePhoto,
    this.skillScore,
    this.userTeamName,
  });

  UserDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json.containsKey('fullName') ? json['fullName'] : '';
    createdAt = json['createdAt'];
    profilePhoto = json['profilePhoto'];
    skillScore = json['skillScore'];
    userTeamName = json.containsKey('username') ? json['username'] : "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['createdAt'] = createdAt;
    data['profilePhoto'] = profilePhoto;
    data['skillScore'] = skillScore;
    data['userTeamName'] = userTeamName;
    return data;
  }
}

class MatchedMatches {
  String? matchId;
  MatchData? matchData;
  ComparisonResults? comparisonResults;

  MatchedMatches({this.matchId, this.matchData, this.comparisonResults});

  MatchedMatches.fromJson(Map<String, dynamic> json) {
    matchId = json['matchId'];
    matchData = json['matchData'] != null
        ? MatchData.fromJson(json['matchData'])
        : null;
    comparisonResults = json['comparisonResults'] != null
        ? ComparisonResults.fromJson(json['comparisonResults'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matchId'] = matchId;
    if (matchData != null) {
      data['matchData'] = matchData!.toJson();
    }
    if (comparisonResults != null) {
      data['comparisonResults'] = comparisonResults!.toJson();
    }
    return data;
  }
}

class MatchData {
  String? seriesId;
  String? startDate;
  dynamic sportId;
  String? state;
  Team1? team1;
  Team1? team2;

  MatchData({
    this.seriesId,
    this.startDate,
    this.sportId,
    this.state,
    this.team1,
    this.team2,
  });

  MatchData.fromJson(Map<String, dynamic> json) {
    seriesId = json['seriesId'];
    startDate = json.containsKey('matchStartTimestamp') &&
            json['matchStartTimestamp'] != null &&
            json['matchStartTimestamp'].toString().isNotEmpty
        ? json['matchStartTimestamp'].toString()
        : (json.containsKey('startDate') ? json['startDate'] : '0');
    sportId = json['sportId'];
    state = json['state'];
    team1 = json['team1'] != null ? Team1.fromJson(json['team1']) : null;
    team2 = json['team2'] != null ? Team1.fromJson(json['team2']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['seriesId'] = seriesId;
    data['startDate'] = startDate;
    data['sportId'] = sportId;
    data['state'] = state;
    if (team1 != null) {
      data['team1'] = team1!.toJson();
    }
    if (team2 != null) {
      data['team2'] = team2!.toJson();
    }
    return data;
  }
}

class ComparisonResults {
  dynamic userMaxPoints;
  String? userTeamName;
  dynamic userteamcount;
  dynamic compareuserMaxPoints;
  String? compareUserTeamName;
  dynamic compareuserteamcount;

  ComparisonResults({
    this.userMaxPoints,
    this.userTeamName,
    this.userteamcount,
    this.compareuserMaxPoints,
    this.compareUserTeamName,
    this.compareuserteamcount,
  });

  ComparisonResults.fromJson(Map<String, dynamic> json) {
    userMaxPoints = json['userMaxPoints'];
    userTeamName = json['userTeamName'];
    userteamcount = json['userTeamCount'];
    compareuserMaxPoints = json['compareUserMaxPoints'];
    compareUserTeamName = json['compareUserTeamName'];
    compareuserteamcount = json['compareUserTeamCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMaxPoints'] = userMaxPoints;
    data['userTeamName'] = userTeamName;
    data['userTeamCount'] = userteamcount;
    data['compareUserMaxPoints'] = compareuserMaxPoints;
    data['compareUserTeamName'] = compareUserTeamName;
    data['compareUserTeamCount'] = compareuserteamcount;
    return data;
  }
}

class Percentage {
  String? userpercentage;
  String? comparepercentage;

  Percentage({this.userpercentage, this.comparepercentage});

  Percentage.fromJson(Map<String, dynamic> json) {
    userpercentage = json['userpercentage'];
    comparepercentage = json['comparepercentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userpercentage'] = userpercentage;
    data['comparepercentage'] = comparepercentage;
    return data;
  }
}
