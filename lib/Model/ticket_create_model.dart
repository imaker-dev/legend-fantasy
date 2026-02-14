class TicketCreateModel {
  List<DataNewTicket>? data;
  String? message;
  int? status;

  TicketCreateModel({this.data, this.message, this.status});

  TicketCreateModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <DataNewTicket>[];
      json['data'].forEach((v) {
        data!.add(DataNewTicket.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}

class DataNewTicket {
  // String? sId;
  // String? userId;
  String? ticketId;
  // String? commentText;
  // String? imageUrl;
  // bool? isAdmin;
  // String? createdAt;
  // bool? isReadByAdmin;
  // bool? isReadByUser;
  // int? iV;

  DataNewTicket(
      {/*this.sId,
        this.userId,*/
        this.ticketId,
       /* this.commentText,
        this.imageUrl,
        this.isAdmin,
        this.createdAt,
        this.isReadByAdmin,
        this.isReadByUser,
        this.iV*/});

  DataNewTicket.fromJson(Map<String, dynamic> json) {
    // sId = json['_id'];
    // userId = json['userId'];
    ticketId = json['ticketId'];
    // commentText = json['commentText'];
    // imageUrl = json['imageUrl'];
    // isAdmin = json['isAdmin'];
    // createdAt = json['createdAt'];
    // isReadByAdmin = json['isReadByAdmin'];
    // isReadByUser = json['isReadByUser'];
    // iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    // data['_id'] = this.sId;
    // data['userId'] = this.userId;
    data['ticketId'] = ticketId;
    // data['commentText'] = this.commentText;
    // data['imageUrl'] = this.imageUrl;
    // data['isAdmin'] = this.isAdmin;
    // data['createdAt'] = this.createdAt;
    // data['isReadByAdmin'] = this.isReadByAdmin;
    // data['isReadByUser'] = this.isReadByUser;
    // data['__v'] = this.iV;
    return data;
  }
}
