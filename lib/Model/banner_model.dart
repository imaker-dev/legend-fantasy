class BannerModel {
  String? message;
  int? status;
  List<DataBanner>? data;
  int? total;
  String? appIconLogo;
  String? logo;
  String? playersImage;
  String? sportsIcon;
  List<Countries>? countries;
  bool? isLicenseMandatory;
  bool? screenShotPermission;
  AndroidSocial? androidSocial;
  IosSocial? iosSocial;


  BannerModel(
      {this.message,
      this.status,
      this.data,
      this.total,
      this.appIconLogo,
      this.logo,
      this.playersImage,
      this.sportsIcon,
        this.countries,
        this.isLicenseMandatory,
        this.screenShotPermission, this.androidSocial,
        this.iosSocial
      });

  BannerModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <DataBanner>[];
      json['data'].forEach((v) {
        data!.add(DataBanner.fromJson(v));
      });
    }
    total = json['total'];
    appIconLogo =json.containsKey('appIconLogo') ? json['appIconLogo'] :'' ;
    logo =json.containsKey('logo') ? json['logo'] : '';
    playersImage =json.containsKey('playersImage') ? json['playersImage'] : '';
    sportsIcon =json.containsKey('sportsIcon') ? json['sportsIcon'] : '';
    isLicenseMandatory =json.containsKey('isLicenseMandatory') ? json['isLicenseMandatory'] : true;
    screenShotPermission =json.containsKey('screenShotPermission') ? json['screenShotPermission'] : false;
    if (json.containsKey('countries')&&json['countries'] != null) {
      countries = <Countries>[];
      json['countries'].forEach((v) {
        countries!.add(Countries.fromJson(v));
      });
    }
    androidSocial =json.containsKey('androidSocial') && json['androidSocial'] != null
        ? AndroidSocial.fromJson(json['androidSocial'])
        : AndroidSocial();
    iosSocial =json.containsKey('iosSocial') && json['iosSocial'] != null
        ? IosSocial.fromJson(json['iosSocial'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    data['appIconLogo'] = appIconLogo;
    data['logo'] = logo;
    data['playersImage'] = playersImage;
    data['isLicenseMandatory'] = isLicenseMandatory;
    data['screenShotPermission'] = screenShotPermission;
    if (countries != null) {
      data['countries'] = countries?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class IosSocial {
  bool? facebook;
  bool? google;
  bool? iosLogin;

  IosSocial({this.facebook, this.google, this.iosLogin});

  IosSocial.fromJson(Map<String, dynamic> json) {
    facebook =json.containsKey('facebook') ?json['facebook']:false;
    google = json.containsKey('google') ?json['google']:false;
    iosLogin =json.containsKey('iosLogin') ? json['iosLogin']:false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['facebook'] = facebook;
    data['google'] = google;
    data['iosLogin'] = iosLogin;
    return data;
  }
}
class AndroidSocial {
  bool? facebook;
  bool? google;

  AndroidSocial({this.facebook, this.google});

  AndroidSocial.fromJson(Map<String, dynamic> json) {
    facebook =json.containsKey('facebook') ? json['facebook']:false;
    google = json.containsKey('google') ?json['google']:false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['facebook'] = facebook;
    data['google'] = google;
    return data;
  }
}
class DataBanner {
  String? sId;
  String? bannerName;
  String? bannerLink;
  String? sportsCategory;
  String? bannerImageName;
  String? bannerContentType;
  String? selectedDate;
  String? bannerSlug;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;
  String? mediaType;
  dynamic scrollTime;
  dynamic sportsId;
  int? iV;

  DataBanner(
      {this.sId,
        this.bannerName,
        this.bannerLink,
        this.sportsCategory,
        this.bannerImageName,
        this.bannerContentType,
        this.selectedDate,
        this.bannerSlug,
        this.isDeleted,
        this.createdAt,
        this.updatedAt,
        this.mediaType,
        this.scrollTime,
        this.sportsId,
        this.iV});

  DataBanner.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    bannerName = json['bannerName'];
    bannerLink = json['bannerLink'];
    sportsCategory = json['sportsCategory'];
    bannerImageName = json['bannerImageName'];
    bannerContentType = json['bannerContentType'];
    selectedDate = json['selectedDate'];
    bannerSlug = json['bannerSlug'];
    isDeleted = json['isDeleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    mediaType = json['mediaType'];
    scrollTime = json['scrollTime'];
    sportsId = json['sportsId'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['bannerName'] = bannerName;
    data['bannerLink'] = bannerLink;
    data['sportsCategory'] = sportsCategory;
    data['bannerImageName'] = bannerImageName;
    data['bannerContentType'] = bannerContentType;
    data['selectedDate'] = selectedDate;
    data['bannerSlug'] = bannerSlug;
    data['isDeleted'] = isDeleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['mediaType'] = mediaType;
    data['scrollTime'] = scrollTime;
    data['sportsId'] = sportsId;
    data['__v'] = iV;
    return data;
  }
}

class Countries {
  String? name;
  String? code;

  Countries({this.name, this.code});

  Countries.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    code = json['code'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['code'] = code;
    return data;
  }
}
