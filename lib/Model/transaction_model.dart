import 'package:fantasy_app/Model/user_details_model.dart';

class TransactionModel {
  String? message;
  int? status;
  List<TransactionData>? data;
  AccountDetails? accountDetails;

  TransactionModel({this.message, this.status, this.data,this.accountDetails});

  TransactionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json.containsKey('data') && json['data'] != null) {
      data = <TransactionData>[];
      json['data'].forEach((v) {
        data!.add(TransactionData.fromJson(v));
      });
    }
    accountDetails =json.containsKey('accountDetails') && json['accountDetails'] != null
        ? AccountDetails.fromJson(json['accountDetails'])
        : AccountDetails();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    if (accountDetails != null) {
      data['accountDetails'] = accountDetails?.toJson();
    }
    return data;
  }
}

class TransactionData {
  String? sId;
  // String? userId;
  // String? accountId;
  // String? entity;
  // dynamic amountDue;
  // String? status;
  // String? orderId;
  // String? action;
  int? statusType;
  String? createdAt;
  String? updatedAt;
  // dynamic iV;
  String? bank;
  Card? card;
  String? method;
  String? paymentId;
  dynamic amount;
  dynamic withdrawAmount;
  String? paymentTypeLogo;
  dynamic balanceWillCredited;
  dynamic depositAmount;
  dynamic discountCredit;
  dynamic taxAmount;
  dynamic taxRate;
  // dynamic transactionType;

  TransactionData(
      {this.sId,
      // this.userId,
      // this.accountId,
      // this.entity,
      // this.amountDue,
      // this.status,
      // this.orderId,
      // this.action,
      this.statusType,
      this.createdAt,
      this.updatedAt,
      //this.iV,
      this.bank,
      this.card,
      this.method,
      this.paymentId,
      this.amount,
      this.withdrawAmount,
      this.paymentTypeLogo,
      this.balanceWillCredited,
      this.depositAmount,
      this.discountCredit,
      this.taxAmount,
      this.taxRate
   //   this.transactionType
      });

  TransactionData.fromJson(Map<String, dynamic> json) {
    sId = json.containsKey('_id') ? json['_id'] : '';
    // userId = json.containsKey('userId') ? json['userId'] : '';
    // accountId = json.containsKey('accountId') ? json['accountId'] : '';
    // entity = json.containsKey('entity') ? json['entity'] : '';
    // amountDue = json.containsKey('amount_due') ? json['amount_due'] : '0';
    withdrawAmount = json.containsKey('amount') ? json['amount'] : '0';
    // status = json.containsKey('status') ? json['status'] : '';
    // orderId = json.containsKey('orderId') ? json['orderId'] : "";
    // action = json.containsKey('action') ? json['action'] : '';
    statusType = json.containsKey('statusType') ? json['statusType'] : 3;
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    // iV = json.containsKey('__v') ? json['__v'] : '';
    bank = json.containsKey('bank') ? json['bank'] : '';
    card = (json.containsKey('card') && json['card'] != null)
        ? Card.fromJson(json['card'])
        : null;
    method = json.containsKey('method') ? json['method'] : 'Bank Transfer';
    paymentId = json.containsKey('paymentId') ? json['paymentId'] : '';
    amount =json.containsKey('statusType')
        ? json['statusType'] ==2
        ? json.containsKey('amount')
        ? json['amount']
        : '0'
        : json['statusType']==3
        ? json.containsKey('amount_due')
        ? json['amount_due']
        : '0'
        : '0'
        : '0';
    paymentTypeLogo =
        json.containsKey('paymentTypeLogo') ? json['paymentTypeLogo'] : '';
    balanceWillCredited =json.containsKey('balanceWillCredited') && json['balanceWillCredited'] != null?  json['balanceWillCredited']:'0';
    depositAmount = json.containsKey('depositAmount') && json['depositAmount'] != null ? json['depositAmount']:'0';
    discountCredit = json.containsKey('discountCredit') && json['discountCredit'] != null?json['discountCredit']:'0';
    taxAmount = json.containsKey('taxAmount')&& json['taxAmount'] != null?json['taxAmount']:'0';
    taxRate = json.containsKey('taxRate')&& json['taxRate'] != null?json['taxRate']:'0';
    // transactionType =
    //     json.containsKey('transactionType') ? json['transactionType'] : '0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    // data['userId'] = userId;
    // data['accountId'] = accountId;
    // data['entity'] = entity;
    // data['amount_due'] = amountDue;
    // data['status'] = status;
    // data['orderId'] = orderId;
  //  data['action'] = action;
    data['statusType'] = statusType;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    // data['__v'] = iV;
    data['bank'] = bank;
    if (card != null) {
      data['card'] = card!.toJson();
    }
    data['method'] = method;
    data['paymentId'] = paymentId;
    data['amount'] = amount;
    data['paymentTypeLogo'] = paymentTypeLogo;
    data['balanceWillCredited'] = balanceWillCredited;
    data['depositAmount'] = depositAmount;
    data['discountCredit'] = discountCredit;
    data['taxAmount'] = taxAmount;
    data['taxRate'] = taxRate;
    // data['transactionType'] = transactionType;
    return data;
  }
}

class Card {
  String? id;
  String? entity;
  String? name;
  String? last4;
  String? network;
  String? type;
  bool? international;
  bool? emi;
  String? subType;

  Card({
    this.id,
    this.entity,
    this.name,
    this.last4,
    this.network,
    this.type,
    this.international,
    this.emi,
    this.subType,
  });

  Card.fromJson(Map<String, dynamic> json) {
    id = json.containsKey('id') ? json['id'] : '';
    entity = json.containsKey('entity') ? json['entity'] : '';
    name = json.containsKey('name') ? json['name'] : '';
    last4 = json.containsKey('last4') ? json['last4'] : '';
    network = json.containsKey('network') ? json['network'] : '';
    type = json.containsKey('type') ? json['type'] : '';
    international =
        json.containsKey('international') ? json['international'] : false;
    emi = json.containsKey('emi') ? json['emi'] : false;
    subType = json.containsKey('sub_type') ? json['sub_type'] : '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['entity'] = entity;
    data['name'] = name;
    data['last4'] = last4;
    data['network'] = network;
    data['type'] = type;
    data['international'] = international;
    data['emi'] = emi;
    data['sub_type'] = subType;

    return data;
  }
}
