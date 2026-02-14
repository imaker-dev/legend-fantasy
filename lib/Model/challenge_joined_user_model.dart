
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';

class ChallengeJoinedUserModel {
  List<ChallengeJoinedUser>? data;
  int? total;
  String? message;
  int? status;

  ChallengeJoinedUserModel({this.data, this.total, this.message, this.status});

  ChallengeJoinedUserModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('data') && json['data'] != null) {
      data = <ChallengeJoinedUser>[];
      json['data'].forEach((v) {
        data?.add(ChallengeJoinedUser.fromJson(v));
      });
    }
    total = json.containsKey('total') ? json['total'] : 0;
    message = json.containsKey('message') ? json['message'] : '';
    status = json.containsKey('status') ? json['status'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class ChallengeJoinedUser {
  List<GroupMembers>? groupMembers;
  List<String>? blockedBy;
  List<String>? muteFor;
  String? sId;
  String? userId;
  String? userName;
  String? userProfilePhoto;
  String? oppositeUserId;
  String? oppositeUserName;
  String? oppositeUserProfilePhoto;
  String? oppositeSkillScore;
  String? skillScore;
  bool? isAccepted;
  bool? blocked;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? groupImage;
  String? groupTitle;
  String? groupDescription;
  String? lastMessage;
  int? currentWinCount;
  int? oppositeWinCount;
  int? unreadCount;
  List<ChatArray>? chatArray;
  List<String>? chatExitedBy;
  bool? requestIgnored;
  bool? chatExited;
  bool? onlyAdmin;

  ChallengeJoinedUser(
      {this.groupMembers,
        this.blockedBy,
        this.muteFor,
      this.sId,
      this.userId,
      this.userName,
      this.userProfilePhoto,
      this.oppositeUserId,
      this.oppositeUserName,
      this.oppositeUserProfilePhoto,
      this.oppositeSkillScore,
      this.skillScore,
      this.isAccepted,
      this.blocked,
      this.createdAt,
      this.updatedAt,
      this.iV,
      this.groupImage,
      this.groupTitle,
      this.groupDescription,
      this.lastMessage,
      this.oppositeWinCount,
      this.currentWinCount,
      this.unreadCount,
        this.chatArray,
        this.chatExitedBy,
        this.requestIgnored,
        this.chatExited,
        this.onlyAdmin,
      });

  ChallengeJoinedUser.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('groupMembers') && json['groupMembers'] != null) {
      groupMembers = <GroupMembers>[];
      json['groupMembers'].forEach((v) {
        groupMembers?.add(GroupMembers.fromJson(v));
      });
    }else{
      groupMembers = <GroupMembers>[];
    }
    blockedBy =json.containsKey('blockedBy') ? json['blockedBy'].cast<String>():[];
    muteFor = json.containsKey('muteFor') ?json['muteFor'].cast<String>():[];
    sId = json.containsKey('_id') ? json['_id'] : '';
    userId = json.containsKey('userId') ? json['userId'] : '';
    userName = json.containsKey('userName') ? json['userName'] : '';
    userProfilePhoto = json.containsKey('userProfilePhoto') ? json['userProfilePhoto'] : '';
    oppositeUserId = json.containsKey('oppositeUserId') ? json['oppositeUserId'] : '';
    oppositeUserName = json.containsKey('oppositeUserName') ? json['oppositeUserName'] : '';
    oppositeUserProfilePhoto = json.containsKey('oppositeUserProfilePhoto')
        ? json['oppositeUserProfilePhoto']
        : ImagePathConstant.networkImage2;
    oppositeSkillScore = json.containsKey('oppositeSkillScore')
        ? json['oppositeSkillScore']
        : '0';
    skillScore = json.containsKey('skillScore') ? json['skillScore'] : '0';
    isAccepted = json.containsKey('isAccepted') ? json['isAccepted'] : false;
    blocked = json.containsKey('blocked') ? json['blocked'] : false;
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    iV = json.containsKey('__v') ? json['__v'] : 0;
    groupImage = json.containsKey('groupImage') ? json['groupImage'] : '';
    groupTitle = json.containsKey('groupTitle') ? json['groupTitle'] : '';
    groupDescription = json.containsKey('groupDescription') ? json['groupDescription'] : '';
    lastMessage = json.containsKey('lastMessage') ? json['lastMessage'] : '';
    currentWinCount = json.containsKey('currentWinCount') ? json['currentWinCount'] : 0;
    oppositeWinCount = json.containsKey('oppositeWinCount') ? json['oppositeWinCount'] : 0;
    unreadCount = json.containsKey('unreadCount') ? json['unreadCount'] : 0;
    requestIgnored = json.containsKey('requestIgnored') ? json['requestIgnored'] : false;
    chatExited = json.containsKey('chatExited') ? json['chatExited'] : false;
    onlyAdmin = json.containsKey('onlyAdmin') ? json['onlyAdmin'] : false;
    chatExitedBy =json.containsKey('chatExitedBy') ? json['chatExitedBy'].cast<String>():[];
    if (json.containsKey('chatArray') && json['chatArray'] != null) {
      chatArray = <ChatArray>[];
      json['chatArray'].forEach((v) {
        chatArray?.add(ChatArray.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (groupMembers != null) {
      data['groupMembers'] = groupMembers!.map((v) => v.toJson()).toList();
    }
    data['blockedBy'] = blockedBy;
    data['muteFor'] = muteFor;
    data['_id'] = sId;
    data['userId'] = userId;
    data['userName'] = userName;
    data['userProfilePhoto'] = userProfilePhoto;
    data['oppositeUserId'] = oppositeUserId;
    data['oppositeUserName'] = oppositeUserName;
    data['oppositeUserProfilePhoto'] = oppositeUserProfilePhoto;
    data['oppositeSkillScore'] = oppositeSkillScore;
    data['skillScore'] = skillScore;
    data['isAccepted'] = isAccepted;
    data['blocked'] = blocked;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['groupImage'] = groupImage;
    data['groupTitle'] = groupTitle;
    data['groupDescription'] = groupDescription;
    data['lastMessage'] = lastMessage;
    data['oppositeWinCount'] = oppositeWinCount;
    data['currentWinCount'] = currentWinCount;
    data['unreadCount'] = unreadCount;
    data['chatExitedBy'] = chatExitedBy;
    data['requestIgnored'] = requestIgnored;
    data['chatExited'] = chatExited;
    data['onlyAdmin'] = onlyAdmin;
    if (chatArray != null) {
      data['chatArray'] = chatArray!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ChatArray {
  String? message;
  String? notification;
  String? heading;
  String? text;
  String? createdAt;
  ContestData? contest;
  UpcomingMatchData? match;
  List<TeamData>? userTeam;
  String? fromUserId;
  String? fromUserImage;
  String? fromUserName;

  ChatArray(this.message, this.notification,this.text,this.heading, this.createdAt, this.contest,
      this.match, this.userTeam, this.fromUserId, this.fromUserImage, this.fromUserName);

  ChatArray.fromJson(Map<String, dynamic> json) {
    message = json.containsKey('message')? json['message']:'';
    notification = json.containsKey('notification')? json['notification']:'';
    heading = json.containsKey('heading')? json['heading']:'';
    text = json.containsKey('text')? json['text']:'';
    createdAt =json.containsKey('createdAt')? json['createdAt']:'';
    fromUserId =json.containsKey('fromUserId')? json['fromUserId']:'';
    fromUserImage =json.containsKey('fromUserImage')? json['fromUserImage']:'';
    fromUserName =json.containsKey('fromUserName')? json['fromUserName']:'';
    if (json.containsKey('userTeams') && json['userTeams'] != null) {
      userTeam = <TeamData>[];
      json['userTeams'].forEach((v) {
        userTeam?.add(TeamData.fromJson(v));
      });
    }
    contest = (json.containsKey('contest') && json['contest'] != null) ? ContestData.fromJson(json['contest']) : ContestData(perUserTeams: 0);
    match = (json.containsKey('match') && json['match'] != null) ? UpcomingMatchData.fromJson(json['match']) : UpcomingMatchData();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['notification'] = notification;
    data['heading'] = heading;
    data['text'] = text;
    data['createdAt'] = createdAt;
    data['fromUserId'] = fromUserId;
    data['fromUserImage'] = fromUserImage;
    data['fromUserName'] = fromUserName;
    if (contest != null) {
      data['contest'] = contest!.toJson();
    }
    if (userTeam != null) {
      data['userTeams'] = userTeam;
    }
    if (match != null) {
      data['match'] = match!.toJson();
    }
    return data;
  }


}


class GroupMembers {
  String? userId;
  bool? isAccepted;
  String? userName;
  String? fullName;
  String? profilePhoto;
  String? fromUserId;
  String? invitedBy;
  bool? isAdmin;

  GroupMembers(
      {this.userId,
      this.isAccepted,
      this.userName,
      this.fullName,
      this.profilePhoto,
      this.fromUserId,
      this.invitedBy,
      this.isAdmin});

  GroupMembers.fromJson(Map<String, dynamic> json) {
    userId = json.containsKey('userId') ? json['userId'] : '';
    isAccepted = json.containsKey('isAccepted') ? json['isAccepted'] : false;
    userName = json.containsKey('userName') ? json['userName'] : '';
    fullName = json.containsKey('fullName') ? json['fullName'] : '';
    profilePhoto = json.containsKey('profilePhoto') ? json['profilePhoto'] : '';
    fromUserId = json.containsKey('fromUserId') ? json['fromUserId'] : '';
    invitedBy = json.containsKey('invitedBy') ? json['invitedBy'] : '';
    isAdmin = json.containsKey('isAdmin') ? json['isAdmin'] : false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['isAccepted'] = isAccepted;
    data['userName'] = userName;
    data['fullName'] = fullName;
    data['profilePhoto'] = profilePhoto;
    data['fromUserId'] = fromUserId;
    data['invitedBy'] = invitedBy;
    data['isAdmin'] = isAdmin;
    return data;
  }
}
