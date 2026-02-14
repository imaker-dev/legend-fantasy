import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/contest_transaction_model.dart';
import 'package:fantasy_app/Model/get_ticket_user_model.dart';
import 'package:fantasy_app/Model/reward_shop_model.dart';
import 'package:fantasy_app/Model/transaction_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';

class NotificationModel {
  List<Data>? data;
  int? status;
  String? message;
  int? total;

  NotificationModel({this.data, this.status,this.message, this.total});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    status = json['status'];
    message = json['mesage'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['mesage'] = message;
    data['total'] = total;
    return data;
  }
}

class Data {
  String? sId;
  String? userId;
  String? title;
  String? body;
  String? token;
  NotificationData? data;
  bool? isDeleted;
  String? imageUrl;
  String? createdAt;
  String? updatedAt;
  int? iV;
  bool? isRead;

  Data(
      {this.sId,
        this.userId,
        this.title,
        this.body,
        this.token,
        this.data,
        this.isDeleted,
        this.createdAt,
        this.updatedAt,
        this.imageUrl,
        this.iV,this.isRead});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    title = json['title'];
    body = json['body'];
    token = json['token'];
    data = json['data'] != null ? NotificationData.fromJson(json['data']) : null;
    isDeleted = json['isDeleted'];
    imageUrl = json.containsKey('imageUrl')?json['imageUrl']:'';
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    isRead = json['isRead'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['title'] = title;
    data['body'] = body;
    data['token'] = token;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['isDeleted'] = isDeleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    data['isRead'] = isRead;
    return data;
  }
}

class NotificationData {
  UpcomingMatchData? match;
  String? teams;
  String? screen;
  ContestData? contest;
  ChallengeJoinedUser?  chat;
  CategoryData? offer ;
  TransactionData? withdrawlData;
  AccountDetails? accountDetails;
  DataTransactionDeposit? winningData;
  TicketUserData? ticketUserData;

  NotificationData({this.match, this.teams, this.screen, this.contest,this.chat,this.offer,this.withdrawlData,this.winningData,this.accountDetails,this.ticketUserData});

  NotificationData.fromJson(Map<String, dynamic> json) {

    match = json['match'] != null ? UpcomingMatchData.fromJson(convertStringToJson(json['match'])) : null;
    teams = json['teams'];
    screen = json['screen'];
    contest = json['contest'] != null ? ContestData.fromJson(json['contest']) : null;
    chat = json['chat'] != null ? ChallengeJoinedUser.fromJson(json['chat']) : null;
    offer = json['offer'] != null ? CategoryData.fromJson(json['offer']) : null;
    withdrawlData = json['withdrawlData'] != null ? TransactionData.fromJson(json['withdrawlData']) : null;
    accountDetails = json['accountDetails'] != null ? AccountDetails.fromJson(json['accountDetails']) : null;
    winningData = json['winningData'] != null ? DataTransactionDeposit.fromJson(json['winningData']) : null;
    ticketUserData = json['ticketData'] != null ? TicketUserData.fromJson(json['ticketData']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (match != null) {
      data['match'] = match!.toJson();
    }
    data['teams'] = teams;
    data['screen'] = screen;
    if (contest != null) {
      data['contest'] = contest!.toJson();
    }
    if (chat != null) {
      data['chat'] = chat!.toJson();
    }
    if (offer != null) {
      data['offer'] = offer!.toJson();
    }
    if (withdrawlData != null) {
      data['withdrawlData'] = withdrawlData!.toJson();
    }
    if (winningData != null) {
      data['winningData'] = winningData!.toJson();
    }
    if (ticketUserData != null) {
      data['ticketData'] = ticketUserData!.toJson();
    }
    return data;
  }
}

