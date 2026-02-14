import 'package:fantasy_app/Constant/image_path_constant.dart';

class ScoreCardModel {
  String? message;
  dynamic status;
  List<ScoreCardData>? data;

  ScoreCardModel({this.message, this.status, this.data});

  ScoreCardModel.fromJson(Map<String, dynamic> json) {
    message =json.containsKey('message') ?json['message']:'';
    status =json.containsKey('status') ? json['status']:0;
    if (json.containsKey('data') && json['data'] != null) {
      data = <ScoreCardData>[];
      json['data'].forEach((v) {
        data!.add(ScoreCardData.fromJson(v));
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

class ScoreCardData {
  dynamic matchId;
  dynamic inningsId;
  dynamic timeScore;
  BatTeamDetails? batTeamDetails;
  BowlTeamDetails? bowlTeamDetails;
  ScoreDetails? scoreDetails;
  ExtrasData? extrasData;
  List<WicketsData>? wicketsData;
  bool? isExpand;

  ScoreCardData(
      {this.matchId,
        this.inningsId,
        this.timeScore,
        this.batTeamDetails,
        this.bowlTeamDetails,
        this.scoreDetails,
        this.extrasData,
        this.isExpand,
        this.wicketsData});

  ScoreCardData.fromJson(Map<String, dynamic> json) {
    matchId = json.containsKey('matchId') ? json['matchId'] : 0;
    inningsId = json.containsKey('inningsId') ? json['inningsId'] : 0;
    timeScore = json.containsKey('timeScore') ? json['timeScore'] : 0;
    isExpand = false;

    batTeamDetails = json.containsKey('batTeamDetails') && json['batTeamDetails'] != null
        ? BatTeamDetails.fromJson(json['batTeamDetails'])
        : BatTeamDetails();

    bowlTeamDetails = json.containsKey('bowlTeamDetails') && json['bowlTeamDetails'] != null
        ? BowlTeamDetails.fromJson(json['bowlTeamDetails'])
        : BowlTeamDetails();

    scoreDetails = json.containsKey('scoreDetails') && json['scoreDetails'] != null
        ? ScoreDetails.fromJson(json['scoreDetails'])
        : ScoreDetails();

    extrasData = json.containsKey('extrasData') && json['extrasData'] != null
        ? ExtrasData.fromJson(json['extrasData'])
        : ExtrasData();

    if (json.containsKey('wicketsData') && json['wicketsData'] != null) {
      wicketsData = <WicketsData>[];
      json['wicketsData'].forEach((v) {
        wicketsData!.add(WicketsData.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['matchId'] = matchId;
    data['inningsId'] = inningsId;
    data['timeScore'] = timeScore;
    if (batTeamDetails != null) {
      data['batTeamDetails'] = batTeamDetails!.toJson();
    }
    if (bowlTeamDetails != null) {
      data['bowlTeamDetails'] = bowlTeamDetails!.toJson();
    }
    if (scoreDetails != null) {
      data['scoreDetails'] = scoreDetails!.toJson();
    }
    if (extrasData != null) {
      data['extrasData'] = extrasData!.toJson();
    }
    if (wicketsData != null) {
      data['wicketsData'] = wicketsData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BatTeamDetails {
  dynamic batTeamId;
  String? batTeamName;
  String? batTeamShortName;
  List<BatsmenData>? batsmenData;

  BatTeamDetails(
      {this.batTeamId,
        this.batTeamName,
        this.batTeamShortName,
        this.batsmenData});

  BatTeamDetails.fromJson(Map<String, dynamic> json) {
    batTeamId = json.containsKey('batTeamId') ? json['batTeamId'] : 0;
    batTeamName = json.containsKey('batTeamName') ? json['batTeamName'] : 'null';
    batTeamShortName = json.containsKey('batTeamShortName') ? json['batTeamShortName'] : '';

    if (json.containsKey('batsmenData') && json['batsmenData'] != null) {
      batsmenData = <BatsmenData>[];
      json['batsmenData'].forEach((v) {
        batsmenData!.add(BatsmenData.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['batTeamId'] = batTeamId;
    data['batTeamName'] = batTeamName;
    data['batTeamShortName'] = batTeamShortName;
    if (batsmenData != null) {
      data['batsmenData'] = batsmenData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BatsmenData {
  dynamic batId;
  String? batName;
  String? batShortName;
  bool? isCaptain;
  bool? isKeeper;
  dynamic runs;
  dynamic balls;
  dynamic dots;
  dynamic fours;
  dynamic sixes;
  dynamic mins;
  dynamic strikeRate;
  dynamic outDesc;
  dynamic bowlerId;
  dynamic fielderId1;
  dynamic fielderId2;
  dynamic fielderId3;
  dynamic ones;
  dynamic twos;
  dynamic threes;
  dynamic fives;
  dynamic boundaries;
  dynamic sixers;
  dynamic wicketCode;
  bool? isOverseas;
  dynamic inMatchChange;
  dynamic playingXIChange;
  String? image;

  BatsmenData(
      {this.batId,
        this.batName,
        this.batShortName,
        this.isCaptain,
        this.isKeeper,
        this.runs,
        this.balls,
        this.dots,
        this.fours,
        this.sixes,
        this.mins,
        this.strikeRate,
        this.outDesc,
        this.bowlerId,
        this.fielderId1,
        this.fielderId2,
        this.fielderId3,
        this.ones,
        this.twos,
        this.threes,
        this.fives,
        this.boundaries,
        this.sixers,
        this.wicketCode,
        this.isOverseas,
        this.inMatchChange,
        this.image,
        this.playingXIChange});

  BatsmenData.fromJson(Map<String, dynamic> json) {
    batId = json.containsKey('batId') ? json['batId'] : 0;
    batName = json.containsKey('batName') ? json['batName'] : '';
    batShortName = json.containsKey('batShortName') ? json['batShortName'] : '';
    isCaptain = json.containsKey('isCaptain') ? json['isCaptain'] : false;
    isKeeper = json.containsKey('isKeeper') ? json['isKeeper'] : false;
    runs = json.containsKey('runs') ? json['runs'] : 0;
    balls = json.containsKey('balls') ? json['balls'] : 0;
    dots = json.containsKey('dots') ? json['dots'] : 0;
    fours = json.containsKey('fours') ? json['fours'] : 0;
    sixes = json.containsKey('sixes') ? json['sixes'] : 0;
    mins = json.containsKey('mins') ? json['mins'] : 0;
    strikeRate = json.containsKey('strikeRate') ? json['strikeRate'] : '';
    outDesc = json.containsKey('outDesc') ? json['outDesc'] : '';
    bowlerId = json.containsKey('bowlerId') ? json['bowlerId'] : 0;
    fielderId1 = json.containsKey('fielderId1') ? json['fielderId1'] : 0;
    fielderId2 = json.containsKey('fielderId2') ? json['fielderId2'] : 0;
    fielderId3 = json.containsKey('fielderId3') ? json['fielderId3'] : 0;
    ones = json.containsKey('ones') ? json['ones'] : 0;
    twos = json.containsKey('twos') ? json['twos'] : 0;
    threes = json.containsKey('threes') ? json['threes'] : 0;
    fives = json.containsKey('fives') ? json['fives'] : 0;
    boundaries = json.containsKey('boundaries') ? json['boundaries'] : 0;
    sixers = json.containsKey('sixers') ? json['sixers'] : 0;
    wicketCode = json.containsKey('wicketCode') ? json['wicketCode'] : '';
    isOverseas = json.containsKey('isOverseas') ? json['isOverseas'] : false;
    inMatchChange = json.containsKey('inMatchChange') ? json['inMatchChange'] : '';
    playingXIChange = json.containsKey('playingXIChange') ? json['playingXIChange'] : '';
    image = json.containsKey('image') ? json['image'] : ImagePathConstant.networkImage2;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['batId'] = batId;
    data['batName'] = batName;
    data['batShortName'] = batShortName;
    data['isCaptain'] = isCaptain;
    data['isKeeper'] = isKeeper;
    data['runs'] = runs;
    data['balls'] = balls;
    data['dots'] = dots;
    data['fours'] = fours;
    data['sixes'] = sixes;
    data['mins'] = mins;
    data['strikeRate'] = strikeRate;
    data['outDesc'] = outDesc;
    data['bowlerId'] = bowlerId;
    data['fielderId1'] = fielderId1;
    data['fielderId2'] = fielderId2;
    data['fielderId3'] = fielderId3;
    data['ones'] = ones;
    data['twos'] = twos;
    data['threes'] = threes;
    data['fives'] = fives;
    data['boundaries'] = boundaries;
    data['sixers'] = sixers;
    data['wicketCode'] = wicketCode;
    data['isOverseas'] = isOverseas;
    data['inMatchChange'] = inMatchChange;
    data['playingXIChange'] = playingXIChange;
    data['image'] = image;
    return data;
  }
}

class BowlTeamDetails {
  dynamic bowlTeamId;
  String? bowlTeamName;
  String? bowlTeamShortName;
  List<BowlersData>? bowlersData;

  BowlTeamDetails(
      {this.bowlTeamId,
        this.bowlTeamName,
        this.bowlTeamShortName,
        this.bowlersData});

  BowlTeamDetails.fromJson(Map<String, dynamic> json) {
    bowlTeamId = json.containsKey('bowlTeamId') ? json['bowlTeamId'] : 0;
    bowlTeamName = json.containsKey('bowlTeamName') ? json['bowlTeamName'] : '';
    bowlTeamShortName = json.containsKey('bowlTeamShortName') ? json['bowlTeamShortName'] : '';

    if (json.containsKey('bowlersData') && json['bowlersData'] != null) {
      bowlersData = <BowlersData>[];
      json['bowlersData'].forEach((v) {
        bowlersData!.add(BowlersData.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bowlTeamId'] = bowlTeamId;
    data['bowlTeamName'] = bowlTeamName;
    data['bowlTeamShortName'] = bowlTeamShortName;
    if (bowlersData != null) {
      data['bowlersData'] = bowlersData!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BowlersData {
  dynamic bowlerId;
  String? bowlName;
  String? bowlShortName;
  bool? isCaptain;
  bool? isKeeper;
  dynamic overs;
  dynamic maidens;
  dynamic runs;
  dynamic wickets;
  dynamic economy;
  dynamic noBalls;
  dynamic wides;
  dynamic dots;
  dynamic balls;
  dynamic runsPerBall;
  bool? isOverseas;
  dynamic inMatchChange;
  dynamic playingXIChange;
  String? image;

  BowlersData(
      {this.bowlerId,
        this.bowlName,
        this.bowlShortName,
        this.isCaptain,
        this.isKeeper,
        this.overs,
        this.maidens,
        this.runs,
        this.wickets,
        this.economy,
        this.noBalls,
        this.wides,
        this.dots,
        this.balls,
        this.runsPerBall,
        this.isOverseas,
        this.inMatchChange,
        this.image,
        this.playingXIChange});

  BowlersData.fromJson(Map<String, dynamic> json) {
    bowlerId = json.containsKey('bowlerId') ? json['bowlerId'] : 0;
    bowlName = json.containsKey('bowlName') ? json['bowlName'] : '';
    bowlShortName = json.containsKey('bowlShortName') ? json['bowlShortName'] : '';
    isCaptain = json.containsKey('isCaptain') ? json['isCaptain'] : false;
    isKeeper = json.containsKey('isKeeper') ? json['isKeeper'] : false;
    overs = json.containsKey('overs') ? json['overs'] : '';
    maidens = json.containsKey('maidens') ? json['maidens'] : 0;
    runs = json.containsKey('runs') ? json['runs'] : 0;
    wickets = json.containsKey('wickets') ? json['wickets'] : 0;
    economy = json.containsKey('economy') ? json['economy'] : 0;
    noBalls = json.containsKey('no_balls') ? json['no_balls'] : 0;
    wides = json.containsKey('wides') ? json['wides'] : 0;
    dots = json.containsKey('dots') ? json['dots'] : 0;
    balls = json.containsKey('balls') ? json['balls'] : 0;
    runsPerBall = json.containsKey('runsPerBall') ? json['runsPerBall'] : 0;
    isOverseas = json.containsKey('isOverseas') ? json['isOverseas'] : false;
    inMatchChange = json.containsKey('inMatchChange') ? json['inMatchChange'] : '';
    playingXIChange = json.containsKey('playingXIChange') ? json['playingXIChange'] : '';
    image = json.containsKey('image') ? json['image'] : ImagePathConstant.networkImage2;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bowlerId'] = bowlerId;
    data['bowlName'] = bowlName;
    data['bowlShortName'] = bowlShortName;
    data['isCaptain'] = isCaptain;
    data['isKeeper'] = isKeeper;
    data['overs'] = overs;
    data['maidens'] = maidens;
    data['runs'] = runs;
    data['wickets'] = wickets;
    data['economy'] = economy;
    data['no_balls'] = noBalls;
    data['wides'] = wides;
    data['dots'] = dots;
    data['balls'] = balls;
    data['runsPerBall'] = runsPerBall;
    data['isOverseas'] = isOverseas;
    data['inMatchChange'] = inMatchChange;
    data['playingXIChange'] = playingXIChange;
    data['image'] = image;
    return data;
  }
}

class ScoreDetails {
  dynamic ballNbr;
  bool? isDeclared;
  bool? isFollowOn;
  dynamic overs;
  dynamic revisedOvers;
  dynamic runRate;
  dynamic runs;
  dynamic wickets;
  dynamic runsPerBall;

  ScoreDetails(
      {this.ballNbr,
        this.isDeclared,
        this.isFollowOn,
        this.overs,
        this.revisedOvers,
        this.runRate,
        this.runs,
        this.wickets,
        this.runsPerBall});

  ScoreDetails.fromJson(Map<String, dynamic> json) {
    ballNbr = json.containsKey('ballNbr') ? json['ballNbr'] : 0;
    isDeclared = json.containsKey('isDeclared') ? json['isDeclared'] : false;
    isFollowOn = json.containsKey('isFollowOn') ? json['isFollowOn'] : false;
    overs = json.containsKey('overs') ? json['overs'] : '';
    revisedOvers = json.containsKey('revisedOvers') ? json['revisedOvers'] : 0;
    runRate = json.containsKey('runRate') ? json['runRate'] : '';
    runs = json.containsKey('runs') ? json['runs'] : 0;
    wickets = json.containsKey('wickets') ? json['wickets'] : 0;
    runsPerBall = json.containsKey('runsPerBall') ? json['runsPerBall'] : 'null';

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ballNbr'] = ballNbr;
    data['isDeclared'] = isDeclared;
    data['isFollowOn'] = isFollowOn;
    data['overs'] = overs;
    data['revisedOvers'] = revisedOvers;
    data['runRate'] = runRate;
    data['runs'] = runs;
    data['wickets'] = wickets;
    data['runsPerBall'] = runsPerBall;
    return data;
  }
}

class ExtrasData {
  dynamic noBalls;
  dynamic totals;
  dynamic byes;
  dynamic penalty;
  dynamic wides;
  dynamic legByes;

  ExtrasData(
      {this.noBalls,
        this.totals,
        this.byes,
        this.penalty,
        this.wides,
        this.legByes});

  ExtrasData.fromJson(Map<String, dynamic> json) {
    noBalls = json.containsKey('noBalls') ? json['noBalls'] : 0;
    totals = json.containsKey('totals') ? json['totals'] : 0;
    byes = json.containsKey('byes') ? json['byes'] : 0;
    penalty = json.containsKey('penalty') ? json['penalty'] : 0;
    wides = json.containsKey('wides') ? json['wides'] : 0;
    legByes = json.containsKey('legByes') ? json['legByes'] : 0;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['noBalls'] = noBalls;
    data['totals'] = totals;
    data['byes'] = byes;
    data['penalty'] = penalty;
    data['wides'] = wides;
    data['legByes'] = legByes;
    return data;
  }
}

class WicketsData {
  dynamic batId;
  String? batName;
  dynamic wktNbr;
  dynamic wktOver;
  dynamic wktRuns;
  dynamic ballNbr;

  WicketsData(
      {this.batId,
        this.batName,
        this.wktNbr,
        this.wktOver,
        this.wktRuns,
        this.ballNbr});

  WicketsData.fromJson(Map<String, dynamic> json) {
    batId = json.containsKey('batId') ? json['batId'] : 0;
    batName = json.containsKey('batName') ? json['batName'] : '';
    wktNbr = json.containsKey('wktNbr') ? json['wktNbr'] : 0;
    wktOver = json.containsKey('wktOver') ? json['wktOver'] : '';
    wktRuns = json.containsKey('wktRuns') ? json['wktRuns'] : 0;
    ballNbr = json.containsKey('ballNbr') ? json['ballNbr'] : 0;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['batId'] = batId;
    data['batName'] = batName;
    data['wktNbr'] = wktNbr;
    data['wktOver'] = wktOver;
    data['wktRuns'] = wktRuns;
    data['ballNbr'] = ballNbr;
    return data;
  }
}
