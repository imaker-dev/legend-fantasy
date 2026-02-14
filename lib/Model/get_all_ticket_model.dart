class GetAllTicketsModel {
  int? status;
  String? message;
  List<AllListTicket>? data;

  GetAllTicketsModel({this.status, this.message, this.data});

  GetAllTicketsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <AllListTicket>[];
      json['data'].forEach((v) {
        data!.add(AllListTicket.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AllListTicket {
  String? sId;
  String? ticketNumber;
  String? queryType;
  String? status;
  String? createdAt;

  AllListTicket(
      {this.sId,
        this.ticketNumber,
        this.queryType,
        this.status,
        this.createdAt});

  AllListTicket.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    ticketNumber = json['ticketNumber'];
    queryType = json['queryType'];
    status = json['status'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['ticketNumber'] = ticketNumber;
    data['queryType'] = queryType;
    data['status'] = status;
    data['createdAt'] = createdAt;
    return data;
  }
}
