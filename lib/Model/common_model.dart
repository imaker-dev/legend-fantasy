class CommonModel {
  int? status;
  String? message;
  String? id;
  String? balance;
  CommonModel(this.status, this.message, this.id, this.balance);

  CommonModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    id = json['id'];
    balance = json['balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['id'] = id;
    data['balance'] = balance;
    return data;
  }
}
