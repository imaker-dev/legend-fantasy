class ScoreModelFootball {
  String? message;
  int? status;
  List<Data>? data;

  ScoreModelFootball({this.message, this.status, this.data});

  ScoreModelFootball.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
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

class Data {
  Team1? team1;
  Team1? team2;
  String? winner;

  Data({this.team1, this.team2, this.winner});

  Data.fromJson(Map<String, dynamic> json) {
    team1 = json['team1'] != null ? Team1.fromJson(json['team1']) : null;
    team2 = json['team2'] != null ? Team1.fromJson(json['team2']) : null;
    winner = json['winner'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (team1 != null) {
      data['team1'] = team1!.toJson();
    }
    if (team2 != null) {
      data['team2'] = team2!.toJson();
    }
    data['winner'] = winner;
    return data;
  }
}

class Team1 {
  String? teamId;
  int? score;
  String? image;
  String? teamName;
  String? teamSName;

  Team1({this.teamId, this.score, this.image, this.teamName, this.teamSName});

  Team1.fromJson(Map<String, dynamic> json) {
    teamId = json['teamId'];
    score = json['score'];
    image = json['image'];
    teamName = json['teamName'];
    teamSName = json['teamSName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teamId'] = teamId;
    data['score'] = score;
    data['image'] = image;
    data['teamName'] = teamName;
    data['teamSName'] = teamSName;
    return data;
  }
}
