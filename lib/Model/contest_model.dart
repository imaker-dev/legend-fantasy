class ContestModel {
  String? message;
  int? status;
  List<ContestTypeData>? data;
  List<ContestTypeArray>? contestTypeArray;

  ContestModel({this.message, this.status, this.data});

  ContestModel.fromJson(Map<String, dynamic> json) {
    message = json.containsKey('message') ? json['message'] : '';
    status = json.containsKey('status') ? json['status'] : 0;
    if (json.containsKey('data') && json['data'] != null) {
      data = <ContestTypeData>[];
      json['data'].forEach((v) {
        data!.add(ContestTypeData.fromJson(v));
      });
    }
    if (json.containsKey('contestTypeArray') &&
        json['contestTypeArray'] != null) {
      contestTypeArray = <ContestTypeArray>[];
      json['contestTypeArray'].forEach((v) {
        contestTypeArray!.add(ContestTypeArray.fromJson(v));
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
    if (contestTypeArray != null) {
      data['contestTypeArray'] =
          contestTypeArray!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ContestTypeData {
  String? contestType;
  String? image;
  List<ContestData>? data;

  ContestTypeData({this.contestType, this.data, this.image});

  ContestTypeData.fromJson(Map<String, dynamic> json) {
    image = json.containsKey('icon') ? json['icon'] : '';
    contestType = json.containsKey('contestType') ? json['contestType'] : '';
    if (json.containsKey('list') && json['list'] != null) {
      data = <ContestData>[];
      json['list'].forEach((v) {
        data?.add(ContestData.fromJson(v));
      });
    }
    //count = json.containsKey('count') ?json['count']:0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['contestType'] = contestType;
    data['image'] = image;
    if (this.data != null) {
      data['list'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ContestTypeArray {
  String? contestType;
  String? image;
  int? count;

  ContestTypeArray({this.contestType, this.count});

  ContestTypeArray.fromJson(Map<String, dynamic> json) {
    image = json.containsKey('icon') ? json['icon'] : '';
    contestType = json.containsKey('contestType') ? json['contestType'] : '';
    count = json.containsKey('count') ? json['count'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['icon'] = image;
    data['contestType'] = contestType;
    data['count'] = count;
    return data;
  }
}

class ContestData {
  String? sId;
  String? contestName;
  String? entryFee;
  dynamic totalWinnigAmount;
  String? sportId;
  String? matchId;
  String? seriesId;
  String? seriesName;
  List<PrizePool>? prizePool;
  int? maxParticipants;
  String? contestType;
  String? matchDesc;
  String? matchFormat;
  String? startDate;
  String? endDate;
  bool? isContestActive;
  String? status;
  int? currentParticipants;
  String? createdAt;
  String? updatedAt;
  String? winnersPercentage;
  String? firstWinningAmount;
  String? contestCode;
  int perUserTeams = 0;
  bool? isFlexible;
  bool? IsPrivateContest;
  bool? newUser;
  String? discountedEntryFee;
  String? privatecontestName;
  dynamic flexTotalWinningAmount;
  dynamic flexFirstWinningAmount;
  List<PrizePool>? flexPool;

  ContestData(
      {this.sId,
      this.contestName,
      this.entryFee,
      this.totalWinnigAmount,
      this.sportId,
      this.matchId,
      this.seriesId,
      this.seriesName,
      this.prizePool,
      this.maxParticipants,
      this.contestType,
      this.matchDesc,
      this.matchFormat,
      this.startDate,
      this.endDate,
      this.isContestActive,
      this.status,
      this.currentParticipants,
      this.createdAt,
      this.updatedAt,
      this.winnersPercentage,
      this.firstWinningAmount,
      this.contestCode,
      this.isFlexible,
      this.IsPrivateContest,
      this.newUser,
      this.discountedEntryFee,
      this.privatecontestName,
      required this.perUserTeams,
      this.flexPool,
      this.flexTotalWinningAmount});

  int get spotsLeft => maxParticipants! - currentParticipants!;

  ContestData.fromJson(Map<String, dynamic> json) {
    sId = json.containsKey('_id') ? json['_id'] : '';
    contestName = json.containsKey('contestName') ? json['contestName'] : '';
    entryFee = json.containsKey('entryFee') ? json['entryFee'] : '0';
    totalWinnigAmount =
        json.containsKey('totalWinnigAmount') ? json['totalWinnigAmount'] : 0;
    sportId = json.containsKey('sportId') ? json['sportId'] : '';
    matchId = json.containsKey('matchId') ? json['matchId'] : '';
    seriesId = json.containsKey('seriesId') ? json['seriesId'] : '';
    seriesName = json.containsKey('seriesName') ? json['seriesName'] : '';

    if (json['prizePool'] != null) {
      prizePool = <PrizePool>[];
      json['prizePool'].forEach((v) {
        prizePool!.add(PrizePool.fromJson(v));
      });
    }
    if (json.containsKey('flexPool') && json['flexPool'] != null) {
      flexPool = <PrizePool>[];
      json['flexPool'].forEach((v) {
        flexPool?.add(PrizePool.fromJson(v));
      });
    }
    maxParticipants =
        json.containsKey('maxParticipants') ? json['maxParticipants'] : 0;
    contestType = json.containsKey('contestType') ? json['contestType'] : '';
    matchDesc = json.containsKey('matchDesc') ? json['matchDesc'] : '';
    matchFormat = json.containsKey('matchFormat') ? json['matchFormat'] : '';
    startDate = json.containsKey('matchStartTimestamp') &&
            json['matchStartTimestamp'] != null &&
            json['matchStartTimestamp'].toString().isNotEmpty
        ? json['matchStartTimestamp'].toString()
        : (json.containsKey('startDate') ? json['startDate'] : '0');
    endDate = json.containsKey('endDate') ? json['endDate'] : '';
    isContestActive =
        json.containsKey('isContestActive') ? json['isContestActive'] : false;
    status = json.containsKey('status') ? json['status'] : '';
    currentParticipants = json.containsKey('currentParticipants')
        ? json['currentParticipants']
        : 0;
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    winnersPercentage =
        json.containsKey('winnersPercentage') ? json['winnersPercentage'] : '0';
    firstWinningAmount = json.containsKey('firstWinningAmount')
        ? json['firstWinningAmount']
        : '0';
    contestCode = json.containsKey('contestCode') ? json['contestCode'] : '';
    isFlexible = json.containsKey('isFlexible') ? json['isFlexible'] : false;
    IsPrivateContest =
        json.containsKey('IsPrivateContest') ? json['IsPrivateContest'] : false;
    discountedEntryFee = json.containsKey('discountedEntryFee')
        ? json['discountedEntryFee']
        : '0';
    newUser = json.containsKey('newUser') ? json['newUser'] : false;
    perUserTeams = json.containsKey('perUserTeams') ? json['perUserTeams'] : 0;
    privatecontestName = json.containsKey('privatecontestName')
        ? json['privatecontestName']
        : '';
    flexTotalWinningAmount = json.containsKey('flexTotalWinningAmount')
        ? json['flexTotalWinningAmount']
        : '0';
    flexFirstWinningAmount = json.containsKey('flexFirstWinningAmount')
        ? json['flexFirstWinningAmount']
        : '0';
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
    data['prizePool'] = prizePool;
    data['flexPool'] = flexPool;
    data['maxParticipants'] = maxParticipants;
    data['contestType'] = contestType;
    data['matchDesc'] = matchDesc;
    data['matchFormat'] = matchFormat;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['isContestActive'] = isContestActive;
    data['status'] = status;
    data['currentParticipants'] = currentParticipants;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['perUserTeams'] = perUserTeams;
    data['newUser'] = newUser;
    data['discountedEntryFee'] = discountedEntryFee;
    data['contestCode'] = contestCode;
    data['isFlexible'] = isFlexible;
    data['IsPrivateContest'] = IsPrivateContest;
    data['flexTotalWinningAmount'] = flexTotalWinningAmount;
    data['flexFirstWinningAmount'] = flexFirstWinningAmount;
    return data;
  }
}

class PrizePool {
  String? range;
  dynamic amountPerParticipant;

  PrizePool({this.range, this.amountPerParticipant});

  PrizePool.fromJson(Map<String, dynamic> json) {
    range = json.containsKey('rankRange') ? json['rankRange'] : '';
    amountPerParticipant =
        json.containsKey('prizePerWinner') ? json['prizePerWinner'] : '0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['range'] = range;
    data['amountPerParticipant'] = amountPerParticipant;
    return data;
  }
}
