class ContestTransactionModel {
  String? message;
  int? status;
  List<DataTransactionDeposit>? data;

  ContestTransactionModel({this.message, this.status, this.data});

  ContestTransactionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <DataTransactionDeposit>[];
      json['data'].forEach((v) {
        data!.add(DataTransactionDeposit.fromJson(v));
      });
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

class DataTransactionDeposit {
  String? sId;
  dynamic winningAmount;
  String? createdAt;
  MatchDetails? matchDetails;
  ContestDetails? contestDetails;
  dynamic entryfee;
  dynamic refund;
  dynamic transactionType;
  dynamic bonusUsed;

  DataTransactionDeposit(
      {
         this.sId,
        this.winningAmount,
        this.createdAt,
        this.matchDetails,
        this.contestDetails,
        this.refund,
        this.entryfee,
        this.transactionType,
        this.bonusUsed,
      });

  DataTransactionDeposit.fromJson(Map<String, dynamic> json) {
     sId = json['_id'];
    winningAmount = json.containsKey('winningAmount')? json['winningAmount']:0;
    createdAt = json['createdAt'];
    matchDetails = json['matchDetails'] != null
        ? MatchDetails.fromJson(json['matchDetails'])
        : null;
    contestDetails = json['contestDetails'] != null
        ? ContestDetails.fromJson(json['contestDetails'])
        : null;
    entryfee = json['entryfee'];
    refund =json.containsKey('refund')? json['refund']:'0';
    transactionType = json.containsKey('transactionType')? json['transactionType']:0;
     bonusUsed = json.containsKey('bonusUsed') && json['bonusUsed'] != null ? json['bonusUsed']:'0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
     data['_id'] = sId;
    data['winningAmount'] = winningAmount;
    data['createdAt'] = createdAt;
    if (matchDetails != null) {
      data['matchDetails'] = matchDetails!.toJson();
    }
    if (contestDetails != null) {
      data['contestDetails'] = contestDetails!.toJson();
    }
    data['entryfee'] = entryfee;
    data['transactionType'] = transactionType;
    data['bonusUsed'] = bonusUsed;
    return data;
  }
}

class MatchDetails {
  Team1? team1;
  Team1? team2;

  MatchDetails({this.team1, this.team2});

  MatchDetails.fromJson(Map<String, dynamic> json) {
    team1 = json['team1'] != null ? Team1.fromJson(json['team1']) : null;
    team2 = json['team2'] != null ? Team1.fromJson(json['team2']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
    teamSName = json.containsKey('teamSName') ? json['teamSName'].toString().length >5? '${json['teamSName'].toString().substring(0,4)}..':json['teamSName']: '';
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

class ContestDetails {
  String? contestName;
  String? entryFee;
  int? totalWinnigAmount;
  String? sportId;
  String? seriesName;
  int? maxParticipants;
  int? currentParticipants;
  String? matchDesc;
  String? matchFormat;
  String? firstWinningAmount;
  String? createdAt;

  ContestDetails(
      {this.contestName,
        this.entryFee,
        this.totalWinnigAmount,
        this.sportId,
        this.seriesName,
        this.maxParticipants,
        this.currentParticipants,
        this.matchDesc,
        this.matchFormat,
        this.firstWinningAmount,
        this.createdAt});

  ContestDetails.fromJson(Map<String, dynamic> json) {
    contestName = json['contestName'];
    entryFee = json['entryFee'];
    totalWinnigAmount = json['totalWinnigAmount'];
    sportId = json['sportId'];
    seriesName = json['seriesName'];
    maxParticipants = json['maxParticipants'];
    currentParticipants = json['currentParticipants'];
    matchDesc = json['matchDesc'];
    matchFormat = json['matchFormat'];
    firstWinningAmount = json['firstWinningAmount'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['contestName'] = contestName;
    data['entryFee'] = entryFee;
    data['totalWinnigAmount'] = totalWinnigAmount;
    data['sportId'] = sportId;
    data['seriesName'] = seriesName;
    data['maxParticipants'] = maxParticipants;
    data['currentParticipants'] = currentParticipants;
    data['matchDesc'] = matchDesc;
    data['matchFormat'] = matchFormat;
    data['firstWinningAmount'] = firstWinningAmount;
    data['createdAt'] = createdAt;
    return data;
  }
}
