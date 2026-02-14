class CommentsModel {
  String? ticketId;
  int? status;
  String? message;

  CommentsModel(
      {this.ticketId,this.status,this.message});

  CommentsModel.fromJson(Map<String, dynamic> json) {
    ticketId = json['ticketId'];
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['ticketId'] = ticketId;
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}
