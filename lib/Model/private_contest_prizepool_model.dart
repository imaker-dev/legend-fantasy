import 'package:fantasy_app/Model/contest_model.dart';

class PrivateContestPrizePoolModel {
  String? message;
  int? status;
  List<PrizePoolData>? data;
  dynamic prizePool;

  PrivateContestPrizePoolModel(
      {this.message, this.status, this.data, this.prizePool});

  PrivateContestPrizePoolModel.fromJson(Map<String, dynamic> json) {
    message =json.containsKey('message')? json['message']:'';
    status =json.containsKey('status')? json['status']:0;
    if (json.containsKey('data') && json['data'] != null) {
      data = <PrizePoolData>[];
      json['data'].forEach((v) {
        data!.add(PrizePoolData.fromJson(v));
      });
    }
    prizePool =json.containsKey('prizepool')? json['prizepool']:0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['prizepool'] = prizePool;
    return data;
  }
}

class PrizePoolData {
  PrizePoolDistribution? prizepoolDistribution;
  int? numberOfWinners;

  PrizePoolData({this.prizepoolDistribution, this.numberOfWinners});

  PrizePoolData.fromJson(Map<String, dynamic> json) {
    prizepoolDistribution =json.containsKey('prizepoolDistribution') && json['prizepoolDistribution'] != null
        ? PrizePoolDistribution.fromJson(json['prizepoolDistribution'])
        : null;
    numberOfWinners =json.containsKey('number_of_winners') ? json['number_of_winners']:0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (prizepoolDistribution != null) {
      data['prizepoolDistribution'] = prizepoolDistribution!.toJson();
    }
    data['number_of_winners'] = numberOfWinners;
    return data;
  }
}

class PrizePoolDistribution {
  List<PrizePool>? distribution;

  PrizePoolDistribution({
    this.distribution,
  });

  PrizePoolDistribution.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('distribution') && json['distribution'] != null) {
      distribution = <PrizePool>[];
      json['distribution'].forEach((v) {
        distribution!.add(PrizePool.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (distribution != null) {
      data['distribution'] = distribution!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
