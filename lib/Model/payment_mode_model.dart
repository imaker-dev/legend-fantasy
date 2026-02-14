class PaymentModeModel {
  String? message;
  int? status;
  Data? data;

  PaymentModeModel({this.message, this.status, this.data});

  PaymentModeModel.fromJson(Map<String, dynamic> json) {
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
  bool? uPI;
  bool? cards;
  bool? eMI;
  bool? netbanking;
  bool? wallet;
  bool? payLater;

  Data(
      {this.uPI,
        this.cards,
        this.eMI,
        this.netbanking,
        this.wallet,
        this.payLater});

  Data.fromJson(Map<String, dynamic> json) {
    uPI = json['UPI'];
    cards = json['Cards'];
    eMI = json['EMI'];
    netbanking = json['Netbanking'];
    wallet = json['Wallet'];
    payLater = json['Pay Later'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['UPI'] = uPI;
    data['Cards'] = cards;
    data['EMI'] = eMI;
    data['Netbanking'] = netbanking;
    data['Wallet'] = wallet;
    data['Pay Later'] = payLater;
    return data;
  }
}
