class WinnerDetailsModel {
  String? message;
  int? status;
  Data? data;

  WinnerDetailsModel({this.message, this.status, this.data});

  WinnerDetailsModel.fromJson(Map<String, dynamic> json) {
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
  dynamic sId;
  dynamic matchId;
  dynamic sportId;
  dynamic seriesId;
  dynamic seriesName;
  dynamic matchDesc;
  dynamic matchFormat;
  dynamic startDate;
  dynamic endDate;
  dynamic state;
  dynamic status;
  Team1? team1;
  Team1? team2;
  dynamic seriesStartDt;
  dynamic seriesEndDt;
  dynamic stateTitle;
  dynamic matchType;
  dynamic team1Image;
  dynamic team2Image;
  dynamic timestamp;
  dynamic createdAt;
  dynamic updatedAt;
  bool? lineUpExist;
  List<ContestDocs>? contestDocs;
  dynamic contestCount;

  Data(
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
      this.seriesStartDt,
      this.seriesEndDt,
      this.stateTitle,
      this.matchType,
      this.team1Image,
      this.team2Image,
      this.timestamp,
      this.createdAt,
      this.updatedAt,
      this.lineUpExist,
      this.contestDocs,
      this.contestCount});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    matchId = json['matchId'];
    sportId = json['sportId'];
    seriesId = json['seriesId'];
    seriesName = json['seriesName'];
    matchDesc = json['matchDesc'];
    matchFormat = json['matchFormat'];
    startDate = json.containsKey('matchStartTimestamp') &&
            json['matchStartTimestamp'] != null &&
            json['matchStartTimestamp'].toString().isNotEmpty
        ? json['matchStartTimestamp'].toString()
        : (json.containsKey('startDate') ? json['startDate'] : '0');
    endDate = json['endDate'];
    state = json['state'];
    status = json['status'];
    team1 = json['team1'] != null ? Team1.fromJson(json['team1']) : null;
    team2 = json['team2'] != null ? Team1.fromJson(json['team2']) : null;
    seriesStartDt = json['seriesStartDt'];
    seriesEndDt = json['seriesEndDt'];
    stateTitle = json['stateTitle'];
    matchType = json['matchType'];
    team1Image = json['team1Image'];
    team2Image = json['team2Image'];
    timestamp = json['timestamp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    lineUpExist = json['lineUpExist'];
    if (json['contestDocs'] != null) {
      contestDocs = <ContestDocs>[];
      json['contestDocs'].forEach((v) {
        contestDocs!.add(ContestDocs.fromJson(v));
      });
    }
    contestCount = json['contestCount'];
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
    data['seriesStartDt'] = seriesStartDt;
    data['seriesEndDt'] = seriesEndDt;
    data['stateTitle'] = stateTitle;
    data['matchType'] = matchType;
    data['team1Image'] = team1Image;
    data['team2Image'] = team2Image;
    data['timestamp'] = timestamp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['lineUpExist'] = lineUpExist;
    if (contestDocs != null) {
      data['contestDocs'] = contestDocs!.map((v) => v.toJson()).toList();
    }
    data['contestCount'] = contestCount;
    return data;
  }
}

class Team1 {
  dynamic teamId;
  dynamic teamName;
  dynamic teamSName;
  dynamic image;

  Team1({this.teamId, this.teamName, this.teamSName, this.image});

  Team1.fromJson(Map<String, dynamic> json) {
    teamId = json['teamId'];
    teamName = json['teamName'];
    teamSName = json.containsKey('teamSName')
        ? json['teamSName'].toString().length > 5
            ? '${json['teamSName'].toString().substring(0, 4)}..'
            : json['teamSName']
        : '';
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

class ContestDocs {
  dynamic sId;
  dynamic contestName;
  dynamic entryFee;
  dynamic totalWinnigAmount;
  dynamic sportId;
  dynamic matchId;
  dynamic seriesId;
  dynamic seriesName;
  dynamic maxParticipants;
  dynamic currentParticipants;
  dynamic contestType;
  dynamic matchDesc;
  dynamic matchFormat;
  dynamic startDate;
  dynamic endDate;
  dynamic status;
  dynamic perUserTeams;
  bool? isContestActive;
  dynamic winnersPercentage;
  dynamic firstWinningAmount;
  dynamic createdAt;
  dynamic updatedAt;
  List<LeaderboardData>? leaderboardData;

  ContestDocs(
      {this.sId,
      this.contestName,
      this.entryFee,
      this.totalWinnigAmount,
      this.sportId,
      this.matchId,
      this.seriesId,
      this.seriesName,
      this.maxParticipants,
      this.currentParticipants,
      this.contestType,
      this.matchDesc,
      this.matchFormat,
      this.startDate,
      this.endDate,
      this.status,
      this.perUserTeams,
      this.isContestActive,
      this.winnersPercentage,
      this.firstWinningAmount,
      this.createdAt,
      this.updatedAt,
      this.leaderboardData});

  ContestDocs.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    contestName = json['contestName'];
    entryFee = json['entryFee'];
    totalWinnigAmount = json['totalWinnigAmount'];
    sportId = json['sportId'];
    matchId = json['matchId'];
    seriesId = json['seriesId'];
    seriesName = json['seriesName'];
    maxParticipants = json['maxParticipants'];
    currentParticipants = json['currentParticipants'];
    contestType = json['contestType'];
    matchDesc = json['matchDesc'];
    matchFormat = json['matchFormat'];
    startDate = json.containsKey('matchStartTimestamp') &&
            json['matchStartTimestamp'] != null &&
            json['matchStartTimestamp'].toString().isNotEmpty
        ? json['matchStartTimestamp'].toString()
        : (json.containsKey('startDate') ? json['startDate'] : '0');
    endDate = json['endDate'];
    status = json['status'];
    perUserTeams = json['perUserTeams'];
    isContestActive = json['isContestActive'];
    winnersPercentage = json['winnersPercentage'];
    firstWinningAmount = json['firstWinningAmount'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['leaderboardData'] != null) {
      leaderboardData = <LeaderboardData>[];
      json['leaderboardData'].forEach((v) {
        leaderboardData!.add(LeaderboardData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['contestName'] = contestName;
    data['entryFee'] = entryFee;
    data['totalWinnigAmount'] = totalWinnigAmount;
    data['sportId'] = sportId;
    data['matchId'] = matchId;
    data['seriesId'] = seriesId;
    data['seriesName'] = seriesName;
    data['maxParticipants'] = maxParticipants;
    data['currentParticipants'] = currentParticipants;
    data['contestType'] = contestType;
    data['matchDesc'] = matchDesc;
    data['matchFormat'] = matchFormat;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['status'] = status;
    data['perUserTeams'] = perUserTeams;
    data['isContestActive'] = isContestActive;
    data['winnersPercentage'] = winnersPercentage;
    data['firstWinningAmount'] = firstWinningAmount;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    if (leaderboardData != null) {
      data['leaderboardData'] =
          leaderboardData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LeaderboardData {
  dynamic userTeamName;
  dynamic totalPoints;
  UserDetails? userDetails;
  dynamic rank;
  dynamic prize;

  LeaderboardData(
      {this.userTeamName,
      this.totalPoints,
      this.userDetails,
      this.rank,
      this.prize});

  LeaderboardData.fromJson(Map<String, dynamic> json) {
    userTeamName = json['userTeamName'];
    totalPoints = json['totalPoints'];
    userDetails = json['userDetails'] != null
        ? UserDetails.fromJson(json['userDetails'])
        : null;
    rank = json['rank'];
    prize = json['prize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userTeamName'] = userTeamName;
    data['totalPoints'] = totalPoints;
    if (userDetails != null) {
      data['venueInfo'] = userDetails!.toJson();
    }
    data['rank'] = rank;
    data['prize'] = prize;
    return data;
  }
}

class UserDetails {
  String? sId;
  String? fullName;
  String? userTeamName;
  String? profilePhoto;
  String? createdAt;

  UserDetails({this.sId, this.fullName, this.userTeamName, this.profilePhoto});

  UserDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    userTeamName = json['userTeamName'];
    profilePhoto = json['profilePhoto'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['userTeamName'] = userTeamName;
    data['profilePhoto'] = profilePhoto;
    data['createdAt'] = createdAt;
    return data;
  }
}
