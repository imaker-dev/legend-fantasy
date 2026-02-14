class TaxationModel {
  TaxData? data;
  List<GstStatements>? gstStatements;
  String? message;
  int? status;

  TaxationModel({this.data, this.gstStatements, this.message, this.status});

  TaxationModel.fromJson(Map<String, dynamic> json) {
    data =json.containsKey('data') && json['data'] != null ? TaxData.fromJson(json['data']) : TaxData();
    if (json.containsKey('gstStatements') && json['gstStatements'] != null) {
      gstStatements = <GstStatements>[];
      json['gstStatements'].forEach((v) {
        gstStatements?.add(GstStatements.fromJson(v));
      });
    }
    message =json.containsKey('message')? json['message']:'';
    status =json.containsKey('status')? json['status']:0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    if (gstStatements != null) {
      data['gstStatements'] =
          gstStatements?.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class TaxData {
  dynamic depositAmount;
  dynamic taxAmount;
  dynamic amount;
  dynamic discountCredit;
  dynamic taxRate;
  dynamic balanceWillCredited;

  TaxData(
      {this.depositAmount,
        this.taxAmount,
        this.amount,
        this.discountCredit,
        this.taxRate,
        this.balanceWillCredited});

  TaxData.fromJson(Map<String, dynamic> json) {
    depositAmount =json.containsKey('depositAmount')? json['depositAmount']:'0';
    taxAmount = json.containsKey('taxAmount')? json['taxAmount']:'0';
    amount = json.containsKey('amount')?json['amount']:'0';
    discountCredit =json.containsKey('discountCredit')? json['discountCredit']:'0';
    taxRate = json.containsKey('taxRate')?json['taxRate']:'0';
    balanceWillCredited = json.containsKey('balanceWillCredited')?json['balanceWillCredited']:'0';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['depositAmount'] = depositAmount;
    data['taxAmount'] = taxAmount;
    data['amount'] = amount;
    data['discountCredit'] = discountCredit;
    data['taxRate'] = taxRate;
    data['balanceWillCredited'] = balanceWillCredited;
    return data;
  }
}

class GstStatements {
  String? sId;
  String? description;
  String? icon;
  bool? isActive;

  GstStatements({this.sId, this.description, this.icon, this.isActive});

  GstStatements.fromJson(Map<String, dynamic> json) {
    sId =json.containsKey('_id')? json['_id']:'';
    description =json.containsKey('description')? json['description']:'';
    icon =json.containsKey('icon')? json['icon']:'';
    isActive = json.containsKey('isActive')?json['isActive']:false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['description'] = description;
    data['icon'] = icon;
    data['isActive'] = isActive;
    return data;
  }
}
