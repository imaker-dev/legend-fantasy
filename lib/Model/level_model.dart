class LevelModel {
  DataLevel? data;
  int? status;

  LevelModel({this.data, this.status});

  LevelModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? DataLevel.fromJson(json['data']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    return data;
  }
}

class DataLevel {
  int? legendCoins;
  String? level;
  String? expiryMessage;
  dynamic levelNumber;
  ReqForNext? reqForNext;

  DataLevel({this.legendCoins, this.level,this.expiryMessage, this.levelNumber, this.reqForNext});

  DataLevel.fromJson(Map<String, dynamic> json) {
    legendCoins = json.containsKey('legendCoins') ? json['legendCoins']:'';
    level = json.containsKey('level') ? json['level']:'';
    expiryMessage = json.containsKey('expiryMessage') ? json['expiryMessage']:'';
    levelNumber = json.containsKey('levelNumber') ? json['levelNumber']:'';
    reqForNext = json['reqForNext'] != null
        ? ReqForNext.fromJson(json['reqForNext'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['legendCoins'] = legendCoins;
    data['level'] = level;
    data['expiryMessage'] = expiryMessage;
    data['levelNumber'] = levelNumber;
    if (reqForNext != null) {
      data['reqForNext'] = reqForNext!.toJson();
    }
    return data;
  }
}

class ReqForNext {
  int? coins;
  int? threshold;
  String? message;
  bool? isLastLevel;

  ReqForNext({this.coins, this.threshold, this.message,this.isLastLevel});

  ReqForNext.fromJson(Map<String, dynamic> json) {
    coins = json['coins'];
    threshold = json['threshold'];
    message = json['message'];
    isLastLevel = json['isLastLevel'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['coins'] = coins;
    data['threshold'] = threshold;
    data['message'] = message;
    data['isLastLevel'] = isLastLevel;
    return data;
  }
}
