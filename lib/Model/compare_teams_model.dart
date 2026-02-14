

import 'package:fantasy_app/Model/player_model.dart';

class CompareTeamsModel {
  Data? data;
  int? status;
  String? message;

  CompareTeamsModel({this.data, this.status, this.message});

  CompareTeamsModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}

class Data {
  String? userTeamId;
  String? compareTeamId;
  List<Players>? commonPlayers;
  List<CurrentUserTeams>? currentUserTeams;
  List<CurrentUserTeams>? compareUserTeams;
  TotalPoints? totalPoints;
  dynamic totalCommonPoints;
  dynamic totalDiffCapPoints;
  DiffCaps? diffCaps;
  DiffPlayers? diffPlayers;
  CurrentUserDetails? currentUserDetails;
  CurrentUserDetails? compareUserDetails;

  Data(
      {this.userTeamId,
        this.compareTeamId,
        this.commonPlayers,
        this.currentUserTeams,
        this.compareUserTeams,
        this.totalPoints,
        this.totalCommonPoints,
        this.totalDiffCapPoints,
        this.diffCaps,
        this.diffPlayers,
        this.currentUserDetails,
        this.compareUserDetails});

  Data.fromJson(Map<String, dynamic> json) {
    userTeamId = json['userTeamId'];
    compareTeamId = json['compareTeamId'];
    if (json['commonPlayers'] != null) {
      commonPlayers = <Players>[];
      json['commonPlayers'].forEach((v) {
        commonPlayers!.add(Players.fromJson(v));
      });
    }
    if (json['currentUserTeams'] != null) {
      currentUserTeams = <CurrentUserTeams>[];
      json['currentUserTeams'].forEach((v) {
        currentUserTeams!.add(CurrentUserTeams.fromJson(v));
      });
    }
    if (json['compareUserTeams'] != null) {
      compareUserTeams = <CurrentUserTeams>[];
      json['compareUserTeams'].forEach((v) {
        compareUserTeams!.add(CurrentUserTeams.fromJson(v));
      });
    }
    totalPoints = json['totalPoints'] != null
        ? TotalPoints.fromJson(json['totalPoints'])
        : null;
    totalCommonPoints = json['totalCommonPoints'];
    totalDiffCapPoints = json['totalDiffCapPoints'];
    diffCaps = json['diffCaps'] != null
        ? DiffCaps.fromJson(json['diffCaps'])
        : null;
    diffPlayers = json['diffPlayers'] != null
        ? DiffPlayers.fromJson(json['diffPlayers'])
        : null;
    currentUserDetails = json['currentUserDetails'] != null
        ? CurrentUserDetails.fromJson(json['currentUserDetails'])
        : null;
    compareUserDetails = json['compareUserDetails'] != null
        ? CurrentUserDetails.fromJson(json['compareUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userTeamId'] = userTeamId;
    data['compareTeamId'] = compareTeamId;
    if (commonPlayers != null) {
      data['commonPlayers'] =
          commonPlayers!.map((v) => v.toJson()).toList();
    }
    if (currentUserTeams != null) {
      data['currentUserTeams'] =
          currentUserTeams!.map((v) => v.toJson()).toList();
    }
    if (compareUserTeams != null) {
      data['compareUserTeams'] =
          compareUserTeams!.map((v) => v.toJson()).toList();
    }
    if (totalPoints != null) {
      data['totalPoints'] = totalPoints!.toJson();
    }
    data['totalCommonPoints'] = totalCommonPoints;
    data['totalDiffCapPoints'] = totalDiffCapPoints;
    if (diffCaps != null) {
      data['diffCaps'] = diffCaps!.toJson();
    }
    if (diffPlayers != null) {
      data['diffPlayers'] = diffPlayers!.toJson();
    }
    if (currentUserDetails != null) {
      data['currentUserDetails'] = currentUserDetails!.toJson();
    }
    if (compareUserDetails != null) {
      data['compareUserDetails'] = compareUserDetails!.toJson();
    }
    return data;
  }
}

class CommonPlayers {
  String? playerId;
  String? teamId;
  String? name;
  String? fullName;
  String? nickName;
  bool? captain;
  String? role;
  bool? keeper;
  bool? substitute;
  String? battingStyle;
  String? bowlingStyle;
  String? image;
  String? faceImageId;
  dynamic credits;
  dynamic points;
  bool? isUserCaptain;
  bool? isUserViceCaptain;
  dynamic captainPointsString;
  dynamic viceCaptainPointsString;
  String? teamSName;

  CommonPlayers(
      {this.playerId,
        this.teamId,
        this.name,
        this.fullName,
        this.nickName,
        this.captain,
        this.role,
        this.keeper,
        this.substitute,
        this.battingStyle,
        this.bowlingStyle,
        this.image,
        this.faceImageId,
        this.credits,
        this.points,
        this.isUserCaptain,
        this.isUserViceCaptain,
        this.captainPointsString,
        this.viceCaptainPointsString,
        this.teamSName});

  CommonPlayers.fromJson(Map<String, dynamic> json) {
    playerId = json['playerId'];
    teamId = json['teamId'];
    name = json['name'];
    fullName = json['fullName'];
    nickName = json['nickName'];
    captain = json['captain'];
    role = json['role'];
    keeper = json['keeper'];
    substitute = json['substitute'];
    battingStyle = json['battingStyle'];
    bowlingStyle = json['bowlingStyle'];
    image = json['image'];
    faceImageId = json['faceImageId'];
    credits = json['credits'];
    points = json['points'];
    isUserCaptain = json['isUserCaptain'];
    isUserViceCaptain = json['isUserViceCaptain'];
    captainPointsString = json['captainPointsString'];
    viceCaptainPointsString = json['viceCaptainPointsString'];
    teamSName = json['teamSName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['playerId'] = playerId;
    data['teamId'] = teamId;
    data['name'] = name;
    data['fullName'] = fullName;
    data['nickName'] = nickName;
    data['captain'] = captain;
    data['role'] = role;
    data['keeper'] = keeper;
    data['substitute'] = substitute;
    data['battingStyle'] = battingStyle;
    data['bowlingStyle'] = bowlingStyle;
    data['image'] = image;
    data['faceImageId'] = faceImageId;
    data['credits'] = credits;
    data['points'] = points;
    data['isUserCaptain'] = isUserCaptain;
    data['isUserViceCaptain'] = isUserViceCaptain;
    data['captainPointsString'] = captainPointsString;
    data['viceCaptainPointsString'] = viceCaptainPointsString;
    data['teamSName'] = teamSName;
    return data;
  }
}

class CurrentUserTeams {
  String? id;
  String? userTeamName;
  dynamic points;
  bool? isSelected;

  CurrentUserTeams({this.id, this.userTeamName, this.points, this.isSelected});

  CurrentUserTeams.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userTeamName = json['userTeamName'];
    points = json['points'];
    isSelected = json['isSelected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userTeamName'] = userTeamName;
    data['points'] = points;
    data['isSelected'] = isSelected;
    return data;
  }
}

class TotalPoints {
  dynamic userTeam;
  dynamic compareTeam;
  String? totalPointsMessage1;
  String? totalPointsMessage2;
  String? flagCode;

  TotalPoints(
      {this.userTeam,
        this.compareTeam,
        this.totalPointsMessage1,
        this.totalPointsMessage2,
        this.flagCode});

  TotalPoints.fromJson(Map<String, dynamic> json) {
    userTeam = json['userTeam'];
    compareTeam = json['compareTeam'];
    totalPointsMessage1 = json['totalPointsMessage1'];
    totalPointsMessage2 = json['totalPointsMessage2'];
    flagCode = json['flagCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userTeam'] = userTeam;
    data['compareTeam'] = compareTeam;
    data['totalPointsMessage1'] = totalPointsMessage1;
    data['totalPointsMessage2'] = totalPointsMessage2;
    data['flagCode'] = flagCode;
    return data;
  }
}

class DiffCaps {
  List<Players>? currentUser;
  List<Players>? comparedUser;
  String? diffCapMessage1;
  String? diffCapMessage2;
  String? diffCapMessage3;
  String? flagCode;

  DiffCaps(
      {this.currentUser,
        this.comparedUser,
        this.diffCapMessage1,
        this.diffCapMessage2,
        this.diffCapMessage3,
        this.flagCode});

  DiffCaps.fromJson(Map<String, dynamic> json) {
    if (json['currentUser'] != null) {
      currentUser = <Players>[];
      json['currentUser'].forEach((v) {
        currentUser!.add(Players.fromJson(v));
      });
    }
    if (json['comparedUser'] != null) {
      comparedUser = <Players>[];
      json['comparedUser'].forEach((v) {
        comparedUser!.add(Players.fromJson(v));
      });
    }
    diffCapMessage1 = json['diffCapMessage1'];
    diffCapMessage2 = json['diffCapMessage2'];
    diffCapMessage3 = json['diffCapMessage3'];
    flagCode = json['flagCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (currentUser != null) {
      data['currentUser'] = currentUser!.map((v) => v.toJson()).toList();
    }
    if (comparedUser != null) {
      data['comparedUser'] = comparedUser!.map((v) => v.toJson()).toList();
    }
    data['diffCapMessage1'] = diffCapMessage1;
    data['diffCapMessage2'] = diffCapMessage2;
    data['diffCapMessage3'] = diffCapMessage3;
    data['flagCode'] = flagCode;
    return data;
  }
}

class DiffPlayers {
  List<Players>? currentUser;
  List<Players>? comparedUser;
  String? diffPlayersMessage1;
  String? diffPlayersMessage2;
  String? diffPlayersMessage3;
  String? flagCode;

  DiffPlayers(
      {this.currentUser,
        this.comparedUser,
        this.diffPlayersMessage1,
        this.diffPlayersMessage2,
        this.diffPlayersMessage3,
        this.flagCode});

  DiffPlayers.fromJson(Map<String, dynamic> json) {
    if (json['currentUser'] != null) {
      currentUser = <Players>[];
      json['currentUser'].forEach((v) {
        currentUser!.add(Players.fromJson(v));
      });
    }
    if (json['comparedUser'] != null) {
      comparedUser = <Players>[];
      json['comparedUser'].forEach((v) {
        comparedUser!.add(Players.fromJson(v));
      });
    }
    diffPlayersMessage1 = json['diffPlayersMessage1'];
    diffPlayersMessage2 = json['diffPlayersMessage2'];
    diffPlayersMessage3 = json['diffPlayersMessage3'];
    flagCode = json['flagCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (currentUser != null) {
      data['currentUser'] = currentUser!.map((v) => v.toJson()).toList();
    }
    if (comparedUser != null) {
      data['comparedUser'] = comparedUser!.map((v) => v.toJson()).toList();
    }
    data['diffPlayersMessage1'] = diffPlayersMessage1;
    data['diffPlayersMessage2'] = diffPlayersMessage2;
    data['diffPlayersMessage3'] = diffPlayersMessage3;
    data['flagCode'] = flagCode;
    return data;
  }
}

class CurrentUser {
  String? playerId;
  String? teamId;
  String? name;
  String? fullName;
  String? nickName;
  bool? captain;
  String? role;
  bool? keeper;
  bool? substitute;
  String? battingStyle;
  String? bowlingStyle;
  String? image;
  String? faceImageId;
  dynamic credits;
  dynamic points;
  bool? isUserCaptain;
  bool? isUserViceCaptain;
  dynamic captainPointsString;
  dynamic viceCaptainPointsString;
  String? teamSName;

  CurrentUser(
      {this.playerId,
        this.teamId,
        this.name,
        this.fullName,
        this.nickName,
        this.captain,
        this.role,
        this.keeper,
        this.substitute,
        this.battingStyle,
        this.bowlingStyle,
        this.image,
        this.faceImageId,
        this.credits,
        this.points,
        this.isUserCaptain,
        this.isUserViceCaptain,
        this.captainPointsString,
        this.viceCaptainPointsString,
        this.teamSName});

  CurrentUser.fromJson(Map<String, dynamic> json) {
    playerId = json['playerId'];
    teamId = json['teamId'];
    name = json['name'];
    fullName = json['fullName'];
    nickName = json['nickName'];
    captain = json['captain'];
    role = json['role'];
    keeper = json['keeper'];
    substitute = json['substitute'];
    battingStyle = json['battingStyle'];
    bowlingStyle = json['bowlingStyle'];
    image = json['image'];
    faceImageId = json['faceImageId'];
    credits = json['credits'];
    points = json['points'];
    isUserCaptain = json['isUserCaptain'];
    isUserViceCaptain = json['isUserViceCaptain'];
    captainPointsString = json['captainPointsString'];
    viceCaptainPointsString = json['viceCaptainPointsString'];
    teamSName = json['teamSName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['playerId'] = playerId;
    data['teamId'] = teamId;
    data['name'] = name;
    data['fullName'] = fullName;
    data['nickName'] = nickName;
    data['captain'] = captain;
    data['role'] = role;
    data['keeper'] = keeper;
    data['substitute'] = substitute;
    data['battingStyle'] = battingStyle;
    data['bowlingStyle'] = bowlingStyle;
    data['image'] = image;
    data['faceImageId'] = faceImageId;
    data['credits'] = credits;
    data['points'] = points;
    data['isUserCaptain'] = isUserCaptain;
    data['isUserViceCaptain'] = isUserViceCaptain;
    data['captainPointsString'] = captainPointsString;
    data['viceCaptainPointsString'] = viceCaptainPointsString;
    data['teamSName'] = teamSName;
    return data;
  }
}

class CurrentUserDetails {
  String? sId;
  String? fullName;
  String? username;
  String? profilePhoto;

  CurrentUserDetails({this.sId, this.fullName, this.profilePhoto,this.username});

  CurrentUserDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    fullName = json['username'];//fullName
    username = json['username'];
    profilePhoto = json['profilePhoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['username'] = username;
    data['profilePhoto'] = profilePhoto;
    return data;
  }
}
