class SportModel {
  List<SportData>? data;
  int? status;
  String? message;

  SportModel({this.data, this.status, this.message});

  SportModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <SportData>[];
      json['data'].forEach((v) {
        data!.add(SportData.fromJson(v));
      });
    }
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['status'] = status;
    data['message'] = message;
    return data;
  }
}

class SportData {
  String? sId;
  String? sportsType;
  int? rank;
  String? imageLink;
  String? skillScore;
  String? name;
  bool? isActive;
  int? iV;

  SportData(
      {this.sId,
        this.sportsType,
        this.rank,
        this.imageLink,
        this.skillScore,
        this.name,
        this.isActive,
        this.iV});

  SportData.fromJson(Map<String, dynamic> json) {
    sId =json.containsKey('_id') ?json['_id']:'';
    sportsType =json.containsKey('sportsType') ? json['sportsType']:'';
    rank = json.containsKey('rank') ?json['rank']:0;
    imageLink = json.containsKey('imageLink') ? json['imageLink']:'';
    skillScore =json.containsKey('skillScore') ? json['skillScore']:'';
    name = json.containsKey('name') ?json['name']:'';
    isActive = json.containsKey('isActive') ?json['isActive']:false;
    iV =json.containsKey('__v') ? json['__v']:0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['sportsType'] = sportsType;
    data['rank'] = rank;
    data['imageLink'] = imageLink;
    data['skillScore'] = skillScore;
    data['name'] = name;
    data['isActive'] = isActive;
    data['__v'] = iV;
    return data;
  }
}
