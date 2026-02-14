class PaymentDetailsModel {
  String? message;
  int? status;
  Data? data;

  PaymentDetailsModel({this.message, this.status, this.data});

  PaymentDetailsModel.fromJson(Map<String, dynamic> json) {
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
  Payment? payment;
  VirtualAccount? virtualAccount;

  Data({this.payment, this.virtualAccount});

  Data.fromJson(Map<String, dynamic> json) {
    payment =
    json['payment'] != null ? Payment.fromJson(json['payment']) : null;
    virtualAccount = json['virtualAccount'] != null
        ? VirtualAccount.fromJson(json['virtualAccount'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (payment != null) {
      data['payment'] = payment!.toJson();
    }
    if (virtualAccount != null) {
      data['virtualAccount'] = virtualAccount!.toJson();
    }
    return data;
  }
}

class Payment {
  String? id;
  String? entity;
  int? amount;
  String? currency;
  String? status;
  String? orderId;
  String? invoiceId;
  bool? international;
  String? method;
  int? amountRefunded;
  String? refundStatus;
  bool? captured;
  String? description;
  String? cardId;
  String? bank;
  String? wallet;
  String? vpa;
  String? email;
  String? contact;
  Notes? notes;
  int? fee;
  int? tax;
  String? errorCode;
  String? errorDescription;
  String? errorSource;
  String? errorStep;
  String? errorReason;
  AcquirerData? acquirerData;
  int? createdAt;
  int? amountPaid;

  Payment(
      {this.id,
        this.entity,
        this.amount,
        this.currency,
        this.status,
        this.orderId,
        this.invoiceId,
        this.international,
        this.method,
        this.amountRefunded,
        this.refundStatus,
        this.captured,
        this.description,
        this.cardId,
        this.bank,
        this.wallet,
        this.vpa,
        this.email,
        this.contact,
        this.notes,
        this.fee,
        this.tax,
        this.errorCode,
        this.errorDescription,
        this.errorSource,
        this.errorStep,
        this.errorReason,
        this.acquirerData,
        this.createdAt,
        this.amountPaid});

  Payment.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    entity = json['entity'];
    amount = json['amount'];
    currency = json['currency'];
    status = json['status'];
    orderId = json['order_id'];
    invoiceId = json['invoice_id'];
    international = json['international'];
    method = json['method'];
    amountRefunded = json['amount_refunded'];
    refundStatus = json['refund_status'];
    captured = json['captured'];
    description = json['description'];
    cardId = json['card_id'];
    bank = json['bank'];
    wallet = json['wallet'];
    vpa = json['vpa'];
    email = json['email'];
    contact = json['contact'];
    notes = json['notes'] != null ? Notes.fromJson(json['notes']) : null;
    fee = json['fee'];
    tax = json['tax'];
    errorCode = json['error_code'];
    errorDescription = json['error_description'];
    errorSource = json['error_source'];
    errorStep = json['error_step'];
    errorReason = json['error_reason'];
    acquirerData = json['acquirer_data'] != null
        ? AcquirerData.fromJson(json['acquirer_data'])
        : null;
    createdAt = json['created_at'];
    amountPaid = json['amount_paid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['entity'] = entity;
    data['amount'] = amount;
    data['currency'] = currency;
    data['status'] = status;
    data['order_id'] = orderId;
    data['invoice_id'] = invoiceId;
    data['international'] = international;
    data['method'] = method;
    data['amount_refunded'] = amountRefunded;
    data['refund_status'] = refundStatus;
    data['captured'] = captured;
    data['description'] = description;
    data['card_id'] = cardId;
    data['bank'] = bank;
    data['wallet'] = wallet;
    data['vpa'] = vpa;
    data['email'] = email;
    data['contact'] = contact;
    if (notes != null) {
      data['notes'] = notes!.toJson();
    }
    data['fee'] = fee;
    data['tax'] = tax;
    data['error_code'] = errorCode;
    data['error_description'] = errorDescription;
    data['error_source'] = errorSource;
    data['error_step'] = errorStep;
    data['error_reason'] = errorReason;
    if (acquirerData != null) {
      data['acquirer_data'] = acquirerData!.toJson();
    }
    data['created_at'] = createdAt;
    data['amount_paid'] = amountPaid;
    return data;
  }
}

class Notes {
  String? userId;
  String? mobileNumber;

  Notes({this.userId, this.mobileNumber});

  Notes.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    mobileNumber = json['mobileNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['mobileNumber'] = mobileNumber;
    return data;
  }
}

class AcquirerData {
  String? bankTransactionId;

  AcquirerData({this.bankTransactionId});

  AcquirerData.fromJson(Map<String, dynamic> json) {
    bankTransactionId = json['bank_transaction_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bank_transaction_id'] = bankTransactionId;
    return data;
  }
}

class VirtualAccount {
  String? sId;
  String? userId;
  dynamic deposit;
  dynamic withdraw;
  dynamic bonus;
  dynamic balance;
  dynamic panStatus;
  String? createdAt;
  String? updatedAt;

  VirtualAccount(
      {this.sId,
        this.userId,
        this.deposit,
        this.withdraw,
        this.bonus,
        this.balance,
        this.panStatus,
        this.createdAt,
        this.updatedAt});

  VirtualAccount.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    deposit = json['deposit'];
    withdraw = json['withdraw'];
    bonus = json['bonus'];
    balance = json['balance'];
    panStatus = json['panStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['deposit'] = deposit;
    data['withdraw'] = withdraw;
    data['bonus'] = bonus;
    data['balance'] = balance;
    data['panStatus'] = panStatus;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
