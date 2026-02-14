class StatementTypeModel {
  String? message;
  int? status;
  Data? data;

  StatementTypeModel({this.message, this.status, this.data});

  StatementTypeModel.fromJson(Map<String, dynamic> json) {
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
  String? sId;
  List<TransactionStatement>? transactionStatement;

  Data({this.sId, this.transactionStatement});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    if (json['transaction_statement'] != null) {
      transactionStatement = <TransactionStatement>[];
      json['transaction_statement'].forEach((v) {
        transactionStatement!.add(TransactionStatement.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    if (transactionStatement != null) {
      data['transaction_statement'] =
          transactionStatement!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class TransactionStatement {
  String? name;
  String? value;
  bool? isActive;
  String? sId;

  TransactionStatement({this.name, this.value, this.isActive, this.sId});

  TransactionStatement.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
    isActive = json['isActive'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['value'] = value;
    data['isActive'] = isActive;
    data['_id'] = sId;
    return data;
  }
}
