class WinnerModel {
  String? message;
  int? status;
  List<DataWinner>? data;
  dynamic totalMatches;
  dynamic currentPage;
  dynamic totalPages;

  WinnerModel(
      {this.message,
      this.status,
      this.data,
      this.totalMatches,
      this.currentPage,
      this.totalPages});

  WinnerModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <DataWinner>[];
      json['data'].forEach((v) {
        data!.add(DataWinner.fromJson(v));
      });
    }
    totalMatches = json['totalMatches'];
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalMatches'] = totalMatches;
    data['currentPage'] = currentPage;
    data['totalPages'] = totalPages;
    return data;
  }
}

class DataWinner {
  String? sId;
  String? matchId;
  dynamic sportId;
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
  String? seriesStartDt;
  String? seriesEndDt;
  String? stateTitle;
  String? matchType;
  String? team1Image;
  String? team2Image;
  String? timestamp;
  String? createdAt;
  String? updatedAt;
  bool? lineUpExist;
  ContestDocs? contestDocs;
  dynamic contestCount;
  List<LeaderboardData>? leaderboardData;

  DataWinner(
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
      this.contestCount,
      this.leaderboardData});

  DataWinner.fromJson(Map<String, dynamic> json) {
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
    contestDocs = json['contestDocs'] != null
        ? ContestDocs.fromJson(json['contestDocs'])
        : null;
    contestCount = json['contestCount'];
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
      data['contestDocs'] = contestDocs!.toJson();
    }
    data['contestCount'] = contestCount;
    if (leaderboardData != null) {
      data['leaderboardData'] =
          leaderboardData!.map((v) => v.toJson()).toList();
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
  String? sId;
  String? contestName;
  String? entryFee;
  dynamic totalWinnigAmount;
  String? sportId;
  String? matchId;
  String? seriesId;
  String? seriesName;
  dynamic maxParticipants;
  dynamic currentParticipants;
  String? contestType;
  String? matchDesc;
  String? matchFormat;
  String? startDate;
  String? endDate;
  String? status;
  dynamic perUserTeams;
  bool? isContestActive;
  String? winnersPercentage;
  String? firstWinningAmount;
  String? createdAt;
  String? updatedAt;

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
      this.updatedAt});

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
    return data;
  }
}

class LeaderboardData {
  String? userTeamName;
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
      data['userDetails'] = userDetails!.toJson();
    }
    data['rank'] = rank;
    data['prize'] = prize;
    return data;
  }
}

class UserDetails {
  String? sId;
  String? fullName;
  String? profilePhoto;

  UserDetails({this.sId, this.fullName, this.profilePhoto});

  UserDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['fullName'];
    profilePhoto = json['profilePhoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['profilePhoto'] = profilePhoto;
    return data;
  }
}
