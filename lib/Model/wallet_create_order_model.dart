class WalletCreateOrderModel {
  String? message;
  int? status;
  Data? data;

  WalletCreateOrderModel({this.message, this.status, this.data});

  WalletCreateOrderModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  Order? order;
  WalletSave? walletSave;

  Data({this.order, this.walletSave});

  Data.fromJson(Map<String, dynamic> json) {
    order = json['order'] != null ? Order.fromJson(json['order']) : null;
    walletSave = json['walletSave'] != null
        ? WalletSave.fromJson(json['walletSave'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (order != null) {
      data['order'] = order!.toJson();
    }
    if (walletSave != null) {
      data['walletSave'] = walletSave!.toJson();
    }
    return data;
  }
}

class Order {
  int? amount;
  int? amountDue;
  int? amountPaid;
  int? attempts;
  int? createdAt;
  String? currency;
  String? entity;
  String? id;
  Notes? notes;
  String? offerId;
  String? receipt;
  String? status;

  Order(
      {this.amount,
        this.amountDue,
        this.amountPaid,
        this.attempts,
        this.createdAt,
        this.currency,
        this.entity,
        this.id,
        this.notes,
        this.offerId,
        this.receipt,
        this.status});

  Order.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    amountDue = json['amount_due'];
    amountPaid = json['amount_paid'];
    attempts = json['attempts'];
    createdAt = json['created_at'];
    currency = json['currency'];
    entity = json['entity'];
    id = json['id'];
    notes = json['notes'] != null ? Notes.fromJson(json['notes']) : null;
    offerId = json['offer_id'];
    receipt = json['receipt'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['amount'] = amount;
    data['amount_due'] = amountDue;
    data['amount_paid'] = amountPaid;
    data['attempts'] = attempts;
    data['created_at'] = createdAt;
    data['currency'] = currency;
    data['entity'] = entity;
    data['id'] = id;
    if (notes != null) {
      data['notes'] = notes!.toJson();
    }
    data['offer_id'] = offerId;
    data['receipt'] = receipt;
    data['status'] = status;
    return data;
  }
}

class Notes {
  String? mobileNumber;
  String? userId;

  Notes({this.mobileNumber, this.userId});

  Notes.fromJson(Map<String, dynamic> json) {
    mobileNumber = json['mobileNumber'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['mobileNumber'] = mobileNumber;
    data['userId'] = userId;
    return data;
  }
}

class WalletSave {
  String? userId;
  String? orderId;
  String? paymentId;
  int? amount;
  String? currency;
  Notes? notes;
  String? status;
  String? entity;
  int? amountDue;
  int? amountPaid;
  String? createdAt;
  String? sId;
  String? createdAtTime;
  String? updatedAt;
  int? iV;

  WalletSave(
      {this.userId,
        this.orderId,
        this.paymentId,
        this.amount,
        this.currency,
        this.notes,
        this.status,
        this.entity,
        this.amountDue,
        this.amountPaid,
        this.createdAt,
        this.sId,
        this.createdAtTime,
        this.updatedAt,
        this.iV});

  WalletSave.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    orderId = json['orderId'];
    paymentId = json['paymentId'];
    amount = json['amount'];
    currency = json['currency'];
    notes = json['notes'] != null ? Notes.fromJson(json['notes']) : null;
    status = json['status'];
    entity = json['entity'];
    amountDue = json['amount_due'];
    amountPaid = json['amount_paid'];
    createdAt = json['created_at'];
    sId = json['_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['orderId'] = orderId;
    data['paymentId'] = paymentId;
    data['amount'] = amount;
    data['currency'] = currency;
    if (notes != null) {
      data['notes'] = notes!.toJson();
    }
    data['status'] = status;
    data['entity'] = entity;
    data['amount_due'] = amountDue;
    data['amount_paid'] = amountPaid;
    data['created_at'] = createdAt;
    data['_id'] = sId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
