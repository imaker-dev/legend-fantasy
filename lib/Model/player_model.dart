import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class PlayerModel {
  int? status;
  List<Data>? data;
  String? message;

  PlayerModel({this.status, this.data, this.message});

  PlayerModel.fromJson(Map<String, dynamic> json) {
    status = json.containsKey('status') ? json['status'] : 0;
    if (json.containsKey('data') && json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    } else {
      data = [];
    }
    message = json.containsKey('message') ? json['message'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  String? matchId;
  String? teamId;
  List<Players>? players;
  int? total;
  String? teamName;
  String? teamSName;
  bool? isLinuUpDeclare;
  LineUpPlayers? lineUpPlayers;

  Data(
      {this.matchId,
      this.teamId,
      this.players,
      this.total,
      this.teamName,
      this.teamSName,
      this.isLinuUpDeclare,
      this.lineUpPlayers});

  Data.fromJson(Map<String, dynamic> json) {
    matchId = json.containsKey('matchId') ? json['matchId'] : '';
    teamId = json.containsKey('teamId') ? json['teamId'].toString() : '';
    teamName = json.containsKey('teamName') ? json['teamName'] : '';
    teamSName = json.containsKey('teamSName') ? json['teamSName'] : '';
    isLinuUpDeclare = json.containsKey('lineUpPlayers') ? true : false;
    if (json.containsKey('players') && json['players'] != null) {
      players = <Players>[];
      json['players'].forEach((v) {
        players!.add(Players.fromJson(v));
      });
    } else {
      players = [];
    }
    total = json.containsKey('total') ? json['total'] : 0;
    if (json.containsKey('lineUpPlayers') && json['lineUpPlayers'] != null) {
      lineUpPlayers = json['lineUpPlayers'] != null
          ? LineUpPlayers.fromJson(json['lineUpPlayers'])
          : null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matchId'] = matchId;
    data['teamId'] = teamId;
    data['teamName'] = teamName;
    data['teamSName'] = teamSName;
    data['lineUpPlayers'] = isLinuUpDeclare;
    if (players != null) {
      data['players'] = players!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    if (lineUpPlayers != null) {
      data['lineUpPlayers'] = lineUpPlayers!.toJson();
    }
    return data;
  }
}

class Players {
  String? sId;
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
  String? points;
  String? selectionPercentage;
  String? asCaptain;
  String? asViceCaptain;
  String? createdAt;
  String? updatedAt;
  String? dOB;
  String? nationality;
  List<LastMatches>? lastMatches;
  dynamic totalWickets;
  dynamic totalRuns;
  dynamic averagePoints;
  dynamic matchesPlayed;
  bool? isUserCaptain;
  bool? isUserViceCaptain;
  dynamic captainPointsString;
  dynamic viceCaptainPointsString;
  String? teamSName;

  Players(
      {this.sId,
      this.playerId,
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
      this.selectionPercentage,
      this.asCaptain,
      this.asViceCaptain,
      this.createdAt,
      this.updatedAt,
      this.dOB,
      this.nationality,
      this.lastMatches,
      this.totalWickets,
      this.totalRuns,
      this.averagePoints,
      this.matchesPlayed,
      this.isUserCaptain,
      this.isUserViceCaptain,
      this.captainPointsString,
      this.viceCaptainPointsString,
      this.teamSName});

  Players.fromJson(Map<String, dynamic> json) {
    sId = json.containsKey('_id') ? json['_id'] : '';
    playerId = json.containsKey('playerId') ? json['playerId'] : '';
    teamId = json.containsKey('teamId') ? json['teamId'] : '';
    name = json.containsKey('name') ? json['name'] : '';
    fullName = json.containsKey('fullName') ? json['fullName'] : '';
    nickName = json.containsKey('nickName') ? json['nickName'] : '';
    captain = json.containsKey('captain') ? json['captain'] : false;
    role = json.containsKey('role') ? json['role'] : '';
    keeper = json.containsKey('keeper') ? json['keeper'] : false;
    substitute = json.containsKey('substitute') ? json['substitute'] : false;
    battingStyle = json.containsKey('battingStyle') ? json['battingStyle'] : '';
    bowlingStyle = json.containsKey('bowlingStyle') ? json['bowlingStyle'] : '';
    image = json.containsKey('image')
        ? json['image']
        : ImagePathConstant.networkImage2;
    faceImageId = json.containsKey('faceImageId') ? json['faceImageId'] : '';
    credits = json.containsKey('credits') ? json['credits'] : 0;
    points = json.containsKey('points')
        ? json['points'].toString()
        : json.containsKey('totalPoints')
            ? json['totalPoints'].toString()
            : '0';
    selectionPercentage = json.containsKey('selectionPercentage')
        ? json['selectionPercentage']
        : '0';
    asCaptain = json.containsKey('asCaptain') ? json['asCaptain'] : '0';
    asViceCaptain =
        json.containsKey('asViceCaptain') ? json['asViceCaptain'] : '0';
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    dOB = json.containsKey('DoB') ? json['DoB'] : '';
    nationality = json.containsKey('nationality') ? json['nationality'] : '';
    totalWickets =
        json.containsKey('totalWickets') ? json['totalWickets'] : '0';
    averagePoints =
        json.containsKey('averagePoints') ? json['averagePoints'] : '0';
    totalRuns = json.containsKey('totalRuns') ? json['totalRuns'] : '0';
    matchesPlayed =
        json.containsKey('matchesPlayed') ? json['matchesPlayed'] : '0';
    isUserCaptain =
        json.containsKey('isUserCaptain') ? json['isUserCaptain'] : false;
    isUserViceCaptain = json.containsKey('isUserViceCaptain')
        ? json['isUserViceCaptain']
        : false;
    captainPointsString = json.containsKey('captainPointsString')
        ? json['captainPointsString']
        : '0';
    viceCaptainPointsString = json.containsKey('viceCaptainPointsString')
        ? json['viceCaptainPointsString']
        : '0';
    teamSName = json.containsKey('teamSName') ? json['teamSName'] : '';
    if (json.containsKey('lastMatches') && json['lastMatches'] != null) {
      lastMatches = <LastMatches>[];
      json['lastMatches'].forEach((v) {
        lastMatches!.add(LastMatches.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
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
    data['selectionPercentage'] = selectionPercentage;
    data['asCaptain'] = asCaptain;
    data['asViceCaptain'] = asViceCaptain;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['DoB'] = dOB;
    data['nationality'] = nationality;
    data['totalWickets'] = totalWickets;
    data['averagePoints'] = averagePoints;
    data['totalRuns'] = totalRuns;
    data['matchesPlayed'] = matchesPlayed;
    data['isUserCaptain'] = isUserCaptain;
    data['isUserViceCaptain'] = isUserViceCaptain;
    data['captainPointsString'] = captainPointsString;
    data['viceCaptainPointsString'] = viceCaptainPointsString;
    data['teamSName'] = teamSName;
    if (lastMatches != null) {
      data['lastMatches'] = lastMatches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LineUpPlayers {
  List<Players>? playing;
  List<Players>? bench;

  LineUpPlayers({this.playing, this.bench});

  LineUpPlayers.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('playing') && json['playing'] != null) {
      playing = <Players>[];
      json['playing'].forEach((v) {
        playing!.add(Players.fromJson(v));
      });
    } else {
      playing = <Players>[];
    }
    if (json.containsKey('bench') && json['bench'] != null) {
      bench = <Players>[];
      json['bench'].forEach((v) {
        bench!.add(Players.fromJson(v));
      });
    } else {
      bench = <Players>[];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (playing != null) {
      data['playing'] = playing!.map((v) => v.toJson()).toList();
    }
    if (bench != null) {
      data['bench'] = bench!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LastMatches {
  String? matchId;
  dynamic points;
  dynamic announced;
  dynamic fours;
  dynamic sixes;
  dynamic strikeRate;
  dynamic ballsFaced;
  dynamic runs;
  dynamic thirtyFiftyHundred;
  dynamic ducks;
  dynamic overs;
  dynamic dotBalls;
  dynamic maidens;
  dynamic stumping;
  dynamic thrower;
  dynamic runOutThrower;
  dynamic catchh;
  dynamic runOutCatcher;
  dynamic wickets;
  dynamic lbwBonus;
  dynamic multipleWicketBonus;
  dynamic economy;
  dynamic battingPoints;
  dynamic bowlingPoints;
  dynamic otherPoints;
  String? startDate;
  String? state;
  String? status;
  Team1? team1;
  Team1? team2;
  dynamic selectionPercentage;
  CalculatePoints? calculatePoints;
  dynamic assist;
  dynamic shotsontarget;
  dynamic goalscored;
  dynamic penaltymissed;
  dynamic yellowcard;
  dynamic redcard;
  dynamic owngoal;
  dynamic shotssaved;
  dynamic cleansheet;
  dynamic chancecreated;
  dynamic starting11;
  dynamic passes;
  dynamic interceptionwon;
  dynamic point;
  dynamic rebounds;
  dynamic assists;
  dynamic fieldGoals;
  dynamic threepointGoals;
  dynamic freethrowsGoals;
  dynamic single;
  dynamic double;
  dynamic triple;
  dynamic battingHomeRuns;
  dynamic battingBaseOnBalls;
  dynamic battingStolenBases;
  dynamic battingAtBats;
  dynamic battingRbi;
  dynamic battingHitByPitch;
  dynamic battingStrikeOuts;
  dynamic raidBonus;
  dynamic successfullRaidTouch;
  dynamic superRaid;
  dynamic unsuccessfulRaid;
  dynamic successfullTackle;
  dynamic superTackle;
  dynamic unsuccessfullTackle;
  dynamic starting7;
  dynamic yellowCard;
  dynamic redCard;
  dynamic greenCard;
  dynamic runOut;

  LastMatches({
    this.matchId,
    this.points,
    this.announced,
    this.fours,
    this.sixes,
    this.strikeRate,
    this.ballsFaced,
    this.runs,
    this.thirtyFiftyHundred,
    this.ducks,
    this.overs,
    this.dotBalls,
    this.maidens,
    this.stumping,
    this.thrower,
    this.runOutThrower,
    this.catchh,
    this.runOutCatcher,
    this.wickets,
    this.lbwBonus,
    this.multipleWicketBonus,
    this.economy,
    this.battingPoints,
    this.bowlingPoints,
    this.otherPoints,
    this.startDate,
    this.state,
    this.status,
    this.team1,
    this.team2,
    this.selectionPercentage,
    this.calculatePoints,
    this.assist,
    this.shotsontarget,
    this.goalscored,
    this.penaltymissed,
    this.yellowcard,
    this.redcard,
    this.owngoal,
    this.shotssaved,
    this.cleansheet,
    this.chancecreated,
    this.starting11,
    this.passes,
    this.interceptionwon,
    this.point,
    this.rebounds,
    this.assists,
    this.fieldGoals,
    this.threepointGoals,
    this.freethrowsGoals,
    this.single,
    this.double,
    this.triple,
    this.battingHomeRuns,
    this.battingBaseOnBalls,
    this.battingStolenBases,
    this.battingAtBats,
    this.battingRbi,
    this.battingHitByPitch,
    this.battingStrikeOuts,
    this.raidBonus,
    this.successfullRaidTouch,
    this.superRaid,
    this.unsuccessfulRaid,
    this.successfullTackle,
    this.superTackle,
    this.unsuccessfullTackle,
    this.starting7,
    this.yellowCard,
    this.redCard,
    this.greenCard,
    this.runOut,
  });

  LastMatches.fromJson(Map<String, dynamic> json) {
    matchId = json.containsKey('matchId') ? json['matchId'] : '';
    points = json.containsKey('points') ? json['points'] : 0;
    announced = json.containsKey('announced') ? json['announced'] : 0;
    fours = json.containsKey('fours') ? json['fours'] : 0;
    sixes = json.containsKey('sixes') ? json['sixes'] : 0;
    strikeRate = json.containsKey('strikeRate') ? json['strikeRate'] : '0';
    ballsFaced = json.containsKey('balls') ? json['balls'] : 0;
    runs = json.containsKey('runs') ? json['runs'] : 0;
    thirtyFiftyHundred =
        json.containsKey('thirtyFiftyHundred') ? json['thirtyFiftyHundred'] : 0;
    ducks = json.containsKey('ducks') ? json['ducks'] : 0;
    overs = json.containsKey('overs') ? json['overs'] : 0;
    dotBalls = json.containsKey('dotBalls') ? json['dotBalls'] : 0;
    maidens = json.containsKey('maidens') ? json['maidens'] : 0;
    stumping = json.containsKey('stumping') ? json['stumping'] : 0;
    thrower = json.containsKey('thrower') ? json['thrower'] : 0;
    runOutThrower =
        json.containsKey('runOutThrower') ? json['runOutThrower'] : 0;
    catchh = json.containsKey('catch') ? json['catch'] : 0;
    runOutCatcher =
        json.containsKey('runOutCatcher') ? json['runOutCatcher'] : 0;
    wickets = json.containsKey('wickets') ? json['wickets'] : 0;
    lbwBonus = json.containsKey('lbwBonus') ? json['lbwBonus'] : 0;
    multipleWicketBonus = json.containsKey('multipleWicketBonus')
        ? json['multipleWicketBonus']
        : 0;
    economy = json.containsKey('economy') ? json['economy'] : 0;
    battingPoints =
        json.containsKey('battingPoints') ? json['battingPoints'] : 0;
    bowlingPoints =
        json.containsKey('bowlingPoints') ? json['bowlingPoints'] : 0;
    otherPoints = json.containsKey('otherPoints') ? json['otherPoints'] : 0;
    startDate = json.containsKey('matchStartTimestamp') &&
            json['matchStartTimestamp'] != null &&
            json['matchStartTimestamp'].toString().isNotEmpty
        ? json['matchStartTimestamp'].toString()
        : (json.containsKey('startDate') ? json['startDate'] : '0');
    state = json.containsKey('state') ? json['state'] : '';
    status = json.containsKey('status') ? json['status'] : '';
    team1 = (json.containsKey('team1') && json['team1'] != null)
        ? Team1.fromJson(json['team1'])
        : Team1();
    team2 = (json.containsKey('team2') && json['team2'] != null)
        ? Team1.fromJson(json['team2'])
        : Team1();
    selectionPercentage = json.containsKey('selectionPercentage')
        ? json['selectionPercentage']
        : '0';
    calculatePoints =
        (json.containsKey('calculatePoints') && json['calculatePoints'] != null)
            ? CalculatePoints.fromJson(json['calculatePoints'])
            : CalculatePoints();
    assist = json.containsKey('assist') ? json['assist'] : 0;
    shotsontarget =
        json.containsKey('shotsontarget') ? json['shotsontarget'] : 0;
    goalscored = json.containsKey('goalscored') ? json['goalscored'] : 0;
    penaltymissed =
        json.containsKey('penaltymissed') ? json['penaltymissed'] : 0;
    yellowcard = json.containsKey('yellowcard') ? json['yellowcard'] : 0;
    redcard = json.containsKey('redcard') ? json['redcard'] : 0;
    owngoal = json.containsKey('owngoal') ? json['owngoal'] : 0;
    shotssaved = json.containsKey('shotssaved') ? json['shotssaved'] : 0;
    cleansheet = json.containsKey('cleansheet') ? json['cleansheet'] : 0;
    chancecreated =
        json.containsKey('chancecreated') ? json['chancecreated'] : 0;
    starting11 = json.containsKey('starting11') ? json['starting11'] : 0;
    passes = json.containsKey('passes') ? json['passes'] : 0;
    interceptionwon =
        json.containsKey('interceptionwon') ? json['interceptionwon'] : 0;
    point = json.containsKey('point') ? json['point'] : 0;
    rebounds = json.containsKey('rebounds') ? json['rebounds'] : 0;
    assists = json.containsKey('assists') ? json['assists'] : 0;
    fieldGoals = json.containsKey('fieldGoals') ? json['fieldGoals'] : 0;
    threepointGoals =
        json.containsKey('threepointGoals') ? json['threepointGoals'] : 0;
    freethrowsGoals =
        json.containsKey('freethrowsGoals') ? json['freethrowsGoals'] : 0;
    single = json.containsKey('single') ? json['single'] : 0;
    double = json.containsKey('double') ? json['double'] : 0;
    triple = json.containsKey('triple') ? json['triple'] : 0;
    battingHomeRuns =
        json.containsKey('battingHomeRuns') ? json['battingHomeRuns'] : 0;
    battingBaseOnBalls =
        json.containsKey('battingBaseOnBalls') ? json['battingBaseOnBalls'] : 0;
    battingStolenBases =
        json.containsKey('battingStolenBases') ? json['battingStolenBases'] : 0;
    battingAtBats =
        json.containsKey('battingAtBats') ? json['battingAtBats'] : 0;
    battingRbi = json.containsKey('battingRbi') ? json['battingRbi'] : 0;
    battingHitByPitch =
        json.containsKey('battingHitByPitch') ? json['battingHitByPitch'] : 0;
    battingStrikeOuts =
        json.containsKey('battingStrikeOuts') ? json['battingStrikeOuts'] : 0;
    raidBonus = json.containsKey('raidBonus') ? json['raidBonus'] : 0;
    successfullRaidTouch = json.containsKey('successfullRaidTouch')
        ? json['successfullRaidTouch']
        : 0;
    superRaid = json.containsKey('superRaid') ? json['superRaid'] : 0;
    unsuccessfulRaid =
        json.containsKey('unsuccessfulRaid') ? json['unsuccessfulRaid'] : 0;
    successfullTackle =
        json.containsKey('successfullTackle') ? json['successfullTackle'] : 0;
    superTackle = json.containsKey('superTackle') ? json['superTackle'] : 0;
    unsuccessfullTackle = json.containsKey('unsuccessfullTackle')
        ? json['unsuccessfullTackle']
        : 0;
    starting7 = json.containsKey('starting7') ? json['starting7'] : 0;
    yellowCard = json.containsKey('yellowCard') ? json['yellowCard'] : 0;
    redCard = json.containsKey('redCard') ? json['redCard'] : 0;
    greenCard = json.containsKey('greenCard') ? json['greenCard'] : 0;
    runOut = json.containsKey('runOut') ? json['runOut'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matchId'] = matchId;
    data['points'] = points;
    data['announced'] = announced;
    data['fours'] = fours;
    data['sixes'] = sixes;
    data['strikeRate'] = strikeRate;
    data['ballsFaced'] = ballsFaced;
    data['runs'] = runs;
    data['thirtyFiftyHundred'] = thirtyFiftyHundred;
    data['ducks'] = ducks;
    data['overs'] = overs;
    data['dotBalls'] = dotBalls;
    data['maidens'] = maidens;
    data['thrower'] = thrower;
    data['runOutThrower'] = runOutThrower;
    data['stumping'] = stumping;
    data['catch'] = catchh;
    data['runOutCatcher'] = runOutCatcher;
    data['wickets'] = wickets;
    data['lbwBonus'] = lbwBonus;
    data['multipleWicketBonus'] = multipleWicketBonus;
    data['economy'] = economy;
    data['battingPoints'] = battingPoints;
    data['bowlingPoints'] = bowlingPoints;
    data['otherPoints'] = otherPoints;
    data['startDate'] = startDate;
    data['state'] = state;
    data['status'] = status;
    if (team1 != null) {
      data['team1'] = team1!.toJson();
    }
    if (team2 != null) {
      data['team2'] = team2!.toJson();
    }
    data['selectionPercentage'] = selectionPercentage;
    if (calculatePoints != null) {
      data['calculatePoints'] = calculatePoints!.toJson();
    }
    data['assist'] = assist;
    data['shotsontarget'] = shotsontarget;
    data['goalscored'] = goalscored;
    data['penaltymissed'] = penaltymissed;
    data['yellowcard'] = yellowcard;
    data['redcard'] = redcard;
    data['owngoal'] = owngoal;
    data['shotssaved'] = shotssaved;
    data['cleansheet'] = cleansheet;
    data['chancecreated'] = chancecreated;
    data['starting11'] = starting11;
    data['passes'] = passes;
    data['interceptionwon'] = interceptionwon;
    data['point'] = point;
    data['rebounds'] = rebounds;
    data['assists'] = assists;
    data['fieldGoals'] = fieldGoals;
    data['threepointGoals'] = threepointGoals;
    data['freethrowsGoals'] = freethrowsGoals;
    data['single'] = single;
    data['double'] = double;
    data['triple'] = triple;
    data['battingHomeRuns'] = battingHomeRuns;
    data['battingBaseOnBalls'] = battingBaseOnBalls;
    data['battingStolenBases'] = battingStolenBases;
    data['battingAtBats'] = battingAtBats;
    data['battingRbi'] = battingRbi;
    data['battingHitByPitch'] = battingHitByPitch;
    data['battingStrikeOuts'] = battingStrikeOuts;
    data['raidBonus'] = raidBonus;
    data['successfullRaidTouch'] = successfullRaidTouch;
    data['superRaid'] = superRaid;
    data['unsuccessfulRaid'] = unsuccessfulRaid;
    data['successfullTackle'] = successfullTackle;
    data['superTackle'] = superTackle;
    data['unsuccessfullTackle'] = unsuccessfullTackle;
    data['starting7'] = starting7;
    data['yellowCard'] = yellowCard;
    data['redCard'] = redCard;
    data['greenCard'] = greenCard;
    data['runOut'] = runOut;
    return data;
  }
}

class CalculatePoints {
  dynamic announced;
  dynamic runs;
  dynamic fours;
  dynamic sixes;
  dynamic strikeRate;
  dynamic balls;
  dynamic thirtyFiftyHundred;
  dynamic ducks;
  dynamic overs;
  dynamic dotBalls;
  dynamic wickets;
  dynamic maidens;
  dynamic stumping;
  dynamic thrower;
  dynamic runOutThrower;
  dynamic catchh;
  dynamic runOutCatcher;
  dynamic lbwBonus;
  dynamic multipleWicketBonus;
  dynamic economy;
  dynamic starting11;
  dynamic assist;
  dynamic shotsontarget;
  dynamic goalscored;
  dynamic penaltymissed;
  dynamic yellowcard;
  dynamic redcard;
  dynamic owngoal;
  dynamic shotssaved;
  dynamic cleansheet;
  dynamic chancecreated;
  dynamic passes;
  dynamic interceptionwon;
  dynamic point;
  dynamic rebounds;
  dynamic assists;
  dynamic fieldGoals;
  dynamic threepointGoals;
  dynamic freethrowsGoals;
  dynamic single;
  dynamic double;
  dynamic triple;
  dynamic battingHomeRuns;
  dynamic battingBaseOnBalls;
  dynamic battingStolenBases;
  dynamic battingAtBats;
  dynamic battingRbi;
  dynamic battingHitByPitch;
  dynamic battingStrikeOuts;
  dynamic raidBonus;
  dynamic successfullRaidTouch;
  dynamic superRaid;
  dynamic unsuccessfulRaid;
  dynamic successfullTackle;
  dynamic superTackle;
  dynamic unsuccessfullTackle;
  dynamic starting7;
  dynamic yellowCard;
  dynamic redCard;
  dynamic greenCard;
  dynamic runOut;

  CalculatePoints({
    this.announced,
    this.runs,
    this.fours,
    this.sixes,
    this.strikeRate,
    this.balls,
    this.thirtyFiftyHundred,
    this.ducks,
    this.overs,
    this.dotBalls,
    this.wickets,
    this.maidens,
    this.stumping,
    this.thrower,
    this.runOutThrower,
    this.catchh,
    this.runOutCatcher,
    this.lbwBonus,
    this.multipleWicketBonus,
    this.economy,
    this.starting11,
    this.assist,
    this.shotsontarget,
    this.goalscored,
    this.penaltymissed,
    this.yellowcard,
    this.redcard,
    this.owngoal,
    this.shotssaved,
    this.cleansheet,
    this.chancecreated,
    this.passes,
    this.interceptionwon,
    this.point,
    this.rebounds,
    this.assists,
    this.fieldGoals,
    this.threepointGoals,
    this.freethrowsGoals,
    this.single,
    this.double,
    this.triple,
    this.battingHomeRuns,
    this.battingBaseOnBalls,
    this.battingStolenBases,
    this.battingAtBats,
    this.battingRbi,
    this.battingHitByPitch,
    this.battingStrikeOuts,
    this.raidBonus,
    this.successfullRaidTouch,
    this.superRaid,
    this.unsuccessfulRaid,
    this.successfullTackle,
    this.superTackle,
    this.unsuccessfullTackle,
    this.starting7,
    this.yellowCard,
    this.redCard,
    this.greenCard,
    this.runOut,
  });

  CalculatePoints.fromJson(Map<String, dynamic> json) {
    announced = json.containsKey('announced') ? json['announced'] : 0;
    runs = json.containsKey('runs') ? json['runs'] : 0;
    fours = json.containsKey('fours') ? json['fours'] : 0;
    sixes = json.containsKey('sixes') ? json['sixes'] : 0;
    strikeRate = json.containsKey('strikeRate') ? json['strikeRate'] : '0';
    balls = json.containsKey('balls') ? json['balls'] : 0;
    thirtyFiftyHundred =
        json.containsKey('thirtyFiftyHundred') ? json['thirtyFiftyHundred'] : 0;
    ducks = json.containsKey('ducks') ? json['ducks'] : 0;
    overs = json.containsKey('overs') ? json['overs'] : '0';
    dotBalls = json.containsKey('dotBalls') ? json['dotBalls'] : 0;
    wickets = json.containsKey('wickets') ? json['wickets'] : 0;
    maidens = json.containsKey('maidens') ? json['maidens'] : 0;
    stumping = json.containsKey('stumping') ? json['stumping'] : 0;
    thrower = json.containsKey('thrower') ? json['thrower'] : 0;
    runOutThrower =
        json.containsKey('runOutThrower') ? json['runOutThrower'] : 0;
    catchh = json.containsKey('catch') ? json['catch'] : 0;
    runOutCatcher =
        json.containsKey('runOutCatcher') ? json['runOutCatcher'] : 0;
    lbwBonus = json.containsKey('lbwBonus') ? json['lbwBonus'] : 0;
    multipleWicketBonus = json.containsKey('multipleWicketBonus')
        ? json['multipleWicketBonus']
        : 0;
    economy = json.containsKey('economy') ? json['economy'] : 0;
    starting11 = json.containsKey('starting11') ? json['starting11'] : 0;
    assist = json.containsKey('assist') ? json['assist'] : 0;
    shotsontarget =
        json.containsKey('shotsontarget') ? json['shotsontarget'] : 0;
    goalscored = json.containsKey('goalscored') ? json['goalscored'] : 0;
    penaltymissed =
        json.containsKey('penaltymissed') ? json['penaltymissed'] : 0;
    yellowcard = json.containsKey('yellowcard') ? json['yellowcard'] : 0;
    redcard = json.containsKey('redcard') ? json['redcard'] : 0;
    owngoal = json.containsKey('owngoal') ? json['owngoal'] : 0;
    shotssaved = json.containsKey('shotssaved') ? json['shotssaved'] : 0;
    cleansheet = json.containsKey('cleansheet') ? json['cleansheet'] : 0;
    chancecreated =
        json.containsKey('chancecreated') ? json['chancecreated'] : 0;
    passes = json.containsKey('passes') ? json['passes'] : 0;
    interceptionwon =
        json.containsKey('interceptionwon') ? json['interceptionwon'] : 0;
    point = json.containsKey('point') ? json['point'] : 0;
    rebounds = json.containsKey('rebounds') ? json['rebounds'] : 0;
    assists = json.containsKey('assists') ? json['assists'] : 0;
    fieldGoals = json.containsKey('fieldGoals') ? json['fieldGoals'] : 0;
    threepointGoals =
        json.containsKey('threepointGoals') ? json['threepointGoals'] : 0;
    freethrowsGoals =
        json.containsKey('freethrowsGoals') ? json['freethrowsGoals'] : 0;
    single = json.containsKey('single') ? json['single'] : 0;
    double = json.containsKey('double') ? json['double'] : 0;
    triple = json.containsKey('triple') ? json['triple'] : 0;
    battingHomeRuns =
        json.containsKey('battingHomeRuns') ? json['battingHomeRuns'] : 0;
    battingBaseOnBalls =
        json.containsKey('battingBaseOnBalls') ? json['battingBaseOnBalls'] : 0;
    battingStolenBases =
        json.containsKey('battingStolenBases') ? json['battingStolenBases'] : 0;
    battingAtBats =
        json.containsKey('battingAtBats') ? json['battingAtBats'] : 0;
    battingRbi = json.containsKey('battingRbi') ? json['battingRbi'] : 0;
    battingHitByPitch =
        json.containsKey('battingHitByPitch') ? json['battingHitByPitch'] : 0;
    battingStrikeOuts =
        json.containsKey('battingStrikeOuts') ? json['battingStrikeOuts'] : 0;
    raidBonus = json.containsKey('raidBonus') ? json['raidBonus'] : 0;
    successfullRaidTouch = json.containsKey('successfullRaidTouch')
        ? json['successfullRaidTouch']
        : 0;
    superRaid = json.containsKey('superRaid') ? json['superRaid'] : 0;
    unsuccessfulRaid =
        json.containsKey('unsuccessfulRaid') ? json['unsuccessfulRaid'] : 0;
    successfullTackle =
        json.containsKey('successfullTackle') ? json['successfullTackle'] : 0;
    superTackle = json.containsKey('superTackle') ? json['superTackle'] : 0;
    unsuccessfullTackle = json.containsKey('unsuccessfullTackle')
        ? json['unsuccessfullTackle']
        : 0;
    starting7 = json.containsKey('starting7') ? json['starting7'] : 0;
    yellowCard = json.containsKey('yellowCard') ? json['yellowCard'] : 0;
    redCard = json.containsKey('redCard') ? json['redCard'] : 0;
    greenCard = json.containsKey('greenCard') ? json['greenCard'] : 0;
    runOut = json.containsKey('runOut') ? json['runOut'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['announced'] = announced;
    data['runs'] = runs;
    data['fours'] = fours;
    data['sixes'] = sixes;
    data['strikeRate'] = strikeRate;
    data['balls'] = balls;
    data['thirtyFiftyHundred'] = thirtyFiftyHundred;
    data['ducks'] = ducks;
    data['overs'] = overs;
    data['dotBalls'] = dotBalls;
    data['wickets'] = wickets;
    data['maidens'] = maidens;
    data['stumping'] = stumping;
    data['thrower'] = thrower;
    data['runOutThrower'] = runOutThrower;
    data['catch'] = catchh;
    data['runOutCatcher'] = runOutCatcher;
    data['lbwBonus'] = lbwBonus;
    data['multipleWicketBonus'] = multipleWicketBonus;
    data['economy'] = economy;
    data['starting11'] = starting11;
    data['assist'] = assist;
    data['shotsontarget'] = shotsontarget;
    data['goalscored'] = goalscored;
    data['penaltymissed'] = penaltymissed;
    data['yellowcard'] = yellowcard;
    data['redcard'] = redcard;
    data['owngoal'] = owngoal;
    data['shotssaved'] = shotssaved;
    data['cleansheet'] = cleansheet;
    data['chancecreated'] = chancecreated;
    data['passes'] = passes;
    data['interceptionwon'] = interceptionwon;
    data['point'] = point;
    data['rebounds'] = rebounds;
    data['assists'] = assists;
    data['fieldGoals'] = fieldGoals;
    data['threepointGoals'] = threepointGoals;
    data['freethrowsGoals'] = freethrowsGoals;
    data['single'] = single;
    data['double'] = double;
    data['triple'] = triple;
    data['battingHomeRuns'] = battingHomeRuns;
    data['battingBaseOnBalls'] = battingBaseOnBalls;
    data['battingStolenBases'] = battingStolenBases;
    data['battingAtBats'] = battingAtBats;
    data['battingRbi'] = battingRbi;
    data['battingHitByPitch'] = battingHitByPitch;
    data['battingStrikeOuts'] = battingStrikeOuts;
    data['raidBonus'] = raidBonus;
    data['successfullRaidTouch'] = successfullRaidTouch;
    data['superRaid'] = superRaid;
    data['unsuccessfulRaid'] = unsuccessfulRaid;
    data['successfullTackle'] = successfullTackle;
    data['superTackle'] = superTackle;
    data['unsuccessfullTackle'] = unsuccessfullTackle;
    data['starting7'] = starting7;
    data['yellowCard'] = yellowCard;
    data['redCard'] = redCard;
    data['greenCard'] = greenCard;
    data['runOut'] = runOut;
    return data;
  }
}
