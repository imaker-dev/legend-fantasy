class GetTicketUserModel {
  int? status;
  String? message;
  TicketUserData? data;

  GetTicketUserModel({this.status, this.message, this.data});

  GetTicketUserModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? TicketUserData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class TicketUserData {
  Ticket? ticket;
  String? sId;
  List<Comments>? comments;

  TicketUserData({this.ticket,this.sId, this.comments});

  TicketUserData.fromJson(Map<String, dynamic> json) {
    ticket =
    json['ticket'] != null ? Ticket.fromJson(json['ticket']) : null;
    sId = json['_id'];
    if (json['comments'] != null) {
      comments = <Comments>[];
      json['comments'].forEach((v) {
        comments!.add(Comments.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (ticket != null) {
      data['ticket'] = ticket!.toJson();
    }
    data['_id'] = sId;
    if (comments != null) {
      data['comments'] = comments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Ticket {
  String? queryType;
  String? issueDescription;
  String? status;
  String? createdAt;
  String? ticketNumber;
  String? supportRating;
  UserDetails? userDetails;

  Ticket(
      {
        this.queryType,
        this.issueDescription,
        this.status,
        this.createdAt,
        this.ticketNumber,
        this.supportRating,
        this.userDetails,
        });

  Ticket.fromJson(Map<String, dynamic> json) {
    queryType = json['queryType'];
    issueDescription = json.containsKey(issueDescription)?json['issueDescription']:"";
    status = json['status'];
    createdAt = json['createdAt'];
    ticketNumber = json['ticketNumber'];
    supportRating = json.containsKey('supportRating')?json['supportRating']:"";
    userDetails = json['userDetails'] != null
        ? UserDetails.fromJson(json['userDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['queryType'] = queryType;
    data['issueDescription'] = issueDescription;
    data['status'] = status;
    data['createdAt'] = createdAt;
    data['ticketNumber'] = ticketNumber;
    data['supportRating'] = supportRating;
    if (userDetails != null) {
      data['userDetails'] = userDetails!.toJson();
    }
    return data;
  }
}

class UserDetails {
  String? fullName;
  String? email;
  String? profilePhoto;

  UserDetails(
      {this.fullName,
        this.email,
        this.profilePhoto,
       });

  UserDetails.fromJson(Map<String, dynamic> json) {
    fullName = json['fullName'];
    email = json['email'];
    profilePhoto = json['profilePhoto'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fullName'] = fullName;
    data['email'] = email;
    data['profilePhoto'] = profilePhoto;
    return data;
  }
}
class Comments {
  String? commentText;
  bool? isAdmin;
  String? createdAt;
  bool? isReadByAdmin;
  bool? isReadByUser;
  String? imageUrl;

  Comments(
      {
        this.commentText,
        this.isAdmin,
        this.createdAt,
        this.isReadByAdmin,
        this.isReadByUser,
        this.imageUrl});

  Comments.fromJson(Map<String, dynamic> json) {
    commentText = json['commentText'];
    isAdmin = json['isAdmin'];
    createdAt = json['createdAt'];
    isReadByAdmin = json['isReadByAdmin'];
    isReadByUser = json['isReadByUser'];
    imageUrl = json['imageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['commentText'] = commentText;
    data['isAdmin'] = isAdmin;
    data['createdAt'] = createdAt;
    data['isReadByAdmin'] = isReadByAdmin;
    data['isReadByUser'] = isReadByUser;
    data['imageUrl'] = imageUrl;
    return data;
  }
}
