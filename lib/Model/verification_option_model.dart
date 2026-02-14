class VerificationOptionModel {
  int? status;
  VerificationOptionData? data;

  VerificationOptionModel({this.status, this.data});

  VerificationOptionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? VerificationOptionData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    return data;
  }
}

class VerificationOptionData {
  KycOptions? kycOptions;
  String? sId;

  VerificationOptionData({this.kycOptions, this.sId});

  VerificationOptionData.fromJson(Map<String, dynamic> json) {
    kycOptions = json['kycOptions'] != null
        ? KycOptions.fromJson(json['kycOptions'])
        : null;
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (kycOptions != null) {
      data['kycOptions'] = kycOptions!.toJson();
    }
    data['_id'] = sId;
    return data;
  }
}

class KycOptions {
  PercentageCalculation? percentageCalculation;
  bool? digiLocker;
  bool? cashFree;
  bool? manual;

  KycOptions(
      {this.percentageCalculation,
        this.digiLocker,
        this.cashFree,
        this.manual});

  KycOptions.fromJson(Map<String, dynamic> json) {
    percentageCalculation = json['percentageCalculation'] != null
        ? PercentageCalculation.fromJson(json['percentageCalculation'])
        : null;
    digiLocker =json.containsKey('digiLocker')? json['digiLocker']:false;
    cashFree =json.containsKey('cashFree')? json['cashFree']:false;
    manual = json.containsKey('manual')?json['manual']:false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (percentageCalculation != null) {
      data['percentageCalculation'] = percentageCalculation!.toJson();
    }
    data['digiLocker'] = digiLocker;
    data['cashFree'] = cashFree;
    data['manual'] = manual;
    return data;
  }
}

class PercentageCalculation {
  bool? panImage;
  bool? aadharImage;
  bool? aadhar;
  bool? pan;
  bool? email;
  bool? dob;
  bool? gender;
  bool? bankVerify;

  PercentageCalculation(
      {this.panImage,
        this.aadharImage,
        this.aadhar,
        this.pan,
        this.email,
        this.dob,
        this.gender,
        this.bankVerify});

  PercentageCalculation.fromJson(Map<String, dynamic> json) {
    panImage = json['panImage'];
    aadharImage = json['aadharImage'];
    aadhar = json['aadhar'];
    pan = json['pan'];
    email = json['email'];
    dob = json['dob'];
    gender = json['gender'];
    bankVerify = json['bankVerify'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['panImage'] = panImage;
    data['aadharImage'] = aadharImage;
    data['aadhar'] = aadhar;
    data['pan'] = pan;
    data['email'] = email;
    data['dob'] = dob;
    data['gender'] = gender;
    data['bankVerify'] = bankVerify;
    return data;
  }
}
