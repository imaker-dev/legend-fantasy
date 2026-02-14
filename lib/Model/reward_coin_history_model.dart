class RewardCoinHistoryModel {
  String? message;
  int? status;
  dynamic totalLegendCoins;
  List<RewardCoin>? data;
  RewardCoinHistoryModel({this.message, this.status, this.totalLegendCoins,this.data});

  RewardCoinHistoryModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    totalLegendCoins = json.containsKey('totalLegendCoins') ? json['totalLegendCoins']:0;
    if (json['data'] != null) {
      data = <RewardCoin>[];
      json['data'].forEach((v) {
        data!.add(RewardCoin.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['totalLegendCoins'] = totalLegendCoins;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RewardCoin {
  String? sId;
  String? userId;
  dynamic legendCoins;
  String? action;
  String? expiryDate;
  int? level;
  int? actionType;
  int? count;
  bool? status;
  String? matchId;
  String? contestId;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? teamVSName;
  bool? isDeduct;


  RewardCoin(
      {this.sId,
        this.userId,
        this.legendCoins,
        this.action,
        this.expiryDate,
        this.level,
        this.actionType,
        this.count,
        this.status,
        this.matchId,
        this.contestId,
        this.createdAt,
        this.updatedAt,
        this.iV,this.teamVSName,this.isDeduct});

  RewardCoin.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    legendCoins = json['legendCoins'];
    action = json['action'];
    expiryDate = json['expiryDate'];
    level = json['level'];
    actionType = json['actionType'];
    count = json['count'];
    status = json['status'];
    matchId = json['matchId'];
    contestId = json['contestId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    teamVSName =  json.containsKey('teamVSName') ? json['teamVSName']:json.containsKey('productName') ?json['productName']:"My Reward";
    isDeduct = json['isDeduct'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['legendCoins'] = legendCoins;
    data['action'] = action;
    data['expiryDate'] = expiryDate;
    data['level'] = level;
    data['actionType'] = actionType;
    data['count'] = count;
    data['status'] = status;
    data['matchId'] = matchId;
    data['contestId'] = contestId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['teamVSName'] = teamVSName;
    data['isDeduct'] = isDeduct;
    return data;
  }
}
