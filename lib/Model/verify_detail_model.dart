class VerifyDetailModel {
  String? message;
  int? status;
  List<VerifyDetailData>? data;

  VerifyDetailModel({this.message, this.status, this.data});

  VerifyDetailModel.fromJson(Map<String, dynamic> json) {
    message =json.containsKey('message')? json['message']:'';
    status = json.containsKey('status')?json['status']:0;
    if(json.containsKey('data') && json['data'] != null){
      data = <VerifyDetailData>[];
      json['data'].forEach((v) {
        data?.add(VerifyDetailData.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VerifyDetailData {
  String? userId;
  dynamic deposit;
  dynamic withdraw;
  dynamic bonus;
  dynamic legendCoins;
  dynamic eligibleWithdraw;
  dynamic balance;
  dynamic referedAmount;
  dynamic referedTime;
  dynamic remainingReferalAmount;
  dynamic totalRefered;
  dynamic parentReferalAmount;
  dynamic parentRemainingReferal;
  String? panStatus;
  String? aadharStatus;
  bool? mobileNumberVerify;
  bool? emailVerify;
  String? bankAccountStatus;
  String? ifscCode;
  String? bankVerificationProofFile;
  String? bankState;
  String? bankName;
  String? bankBranch;
  dynamic bankACNumber;
  String? sId;
  String? createdAt;
  String? updatedAt;
  String? refId;
  bool? aadharVerifyStatus;
  bool? panVerifyStatus;
  String? panName;
  dynamic panNumber;
  String? panImage;
  String? aadharImage1;
  String? aadharImage2;
  String? mobileNumber;
  String? email;
  String? path;
  bool? walletActive;
  AadharDetails? aadharDetails;
  PanDetails? panDetails;
  dynamic minimumWidrawAmount;

  VerifyDetailData(
      {this.userId,
        this.deposit,
        this.withdraw,
        this.bonus,
        this.legendCoins,
        this.eligibleWithdraw,
        this.balance,
        this.referedAmount,
        this.referedTime,
        this.remainingReferalAmount,
        this.totalRefered,
        this.parentReferalAmount,
        this.parentRemainingReferal,
        this.panStatus,
        this.aadharStatus,
        this.mobileNumberVerify,
        this.emailVerify,
        this.bankAccountStatus,
        this.ifscCode,
        this.bankVerificationProofFile,
        this.bankState,
        this.bankName,
        this.bankBranch,
        this.bankACNumber,
        this.sId,
        this.createdAt,
        this.updatedAt,this.refId,
        this.aadharVerifyStatus,
        this.panVerifyStatus,
        this.panName,
        this.panNumber,
        this.panImage,
        this.aadharImage1,
        this.aadharImage2,
        this.email,
        this.mobileNumber,
        this.path,
        this.walletActive,
        this.aadharDetails,
        this.panDetails,
        this.minimumWidrawAmount
      });

  VerifyDetailData.fromJson(Map<String, dynamic> json) {
    userId = json.containsKey('status') ? json['status'] : '';
    deposit = json.containsKey('deposit') ? json['deposit'] : '';
    withdraw = json.containsKey('withdraw') ? json['withdraw'] : '';
    bonus = json.containsKey('bonus') ? json['bonus'] : '0';
    legendCoins = json.containsKey('legendCoins') ? json['legendCoins'] : '';
    eligibleWithdraw = json.containsKey('eligibleWithdraw') ? json['eligibleWithdraw'] : '';
    balance = json.containsKey('balance') ? json['balance'] : '';
    referedAmount = json.containsKey('referedAmount') ? json['referedAmount'] : '';
    referedTime = json.containsKey('referedTime') ? json['referedTime'] : '';
    remainingReferalAmount = json.containsKey('remainingReferalAmount') ? json['remainingReferalAmount'] : '';
    totalRefered = json.containsKey('totalRefered') ? json['totalRefered'] : '';
    parentReferalAmount = json.containsKey('parentReferalAmount') ? json['parentReferalAmount'] : '';
    parentRemainingReferal = json.containsKey('parentRemainingReferal') ? json['parentRemainingReferal'] : '';
    panStatus = json.containsKey('panStatus') ? json['panStatus'] : '';
    aadharStatus = json.containsKey('aadharStatus') ? json['aadharStatus'] : '';
    mobileNumberVerify = json.containsKey('mobileNumberVerify') ? json['mobileNumberVerify'] : false;
    emailVerify = json.containsKey('emailVerify') ? json['emailVerify'] : false;
    bankAccountStatus = json.containsKey('bankAccountStatus') ? json['bankAccountStatus'] : '';
    ifscCode = json.containsKey('ifscCode') ? json['ifscCode'] : '';
    bankVerificationProofFile = json.containsKey('bankVerificationProofFile') ? json['bankVerificationProofFile'] : '';
    bankState = json.containsKey('bankState') ? json['bankState'] : '';
    bankName = json.containsKey('bankName') ? json['bankName'] : '';
    bankBranch = json.containsKey('bankBranch') ? json['bankBranch'] : '';
    bankACNumber = json.containsKey('bankACNumber') ? json['bankACNumber'] : 0;
    sId = json.containsKey('_id') ? json['_id'] : '';
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    refId = json.containsKey('ref_id') ? json['ref_id'] : '';
    aadharVerifyStatus = json.containsKey('aadharVerifyStatus') ? json['aadharVerifyStatus'] : false;
    panVerifyStatus = json.containsKey('panVerifyStatus') ? json['panVerifyStatus'] : false;
    panName = json.containsKey('panName') ? json['panName'] : '';
    panNumber = json.containsKey('panNumber') ? json['panNumber'] : '';
    panImage = json.containsKey('panImage') ? json['panImage'] : '';
    aadharImage1 = json.containsKey('aadharImage1') ? json['aadharImage1'] : '';
    aadharImage2 = json.containsKey('aadharImage2') ? json['aadharImage2'] : '';
    mobileNumber = json.containsKey('mobileNumber') ? json['mobileNumber'] : '';
    email = json.containsKey('email') ? json['email'] : '';
    path = json.containsKey('path') ? json['path'] : '';
    walletActive = json.containsKey('walletActive') ? json['walletActive'] : true;
    aadharDetails = json['aadharDetails'] != null
        ? AadharDetails.fromJson(json['aadharDetails'])
        : null;
    panDetails = json['panDetails'] != null
        ? PanDetails.fromJson(json['panDetails'])
        : null;
    minimumWidrawAmount = json.containsKey('minimumWidrawAmount') ? json['minimumWidrawAmount'] : 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userId'] = userId;
    data['deposit'] = deposit;
    data['withdraw'] = withdraw;
    data['bonus'] = bonus;
    data['legendCoins'] = legendCoins;
    data['eligibleWithdraw'] = eligibleWithdraw;
    data['balance'] = balance;
    data['referedAmount'] = referedAmount;
    data['referedTime'] = referedTime;
    data['remainingReferalAmount'] = remainingReferalAmount;
    data['totalRefered'] = totalRefered;
    data['parentReferalAmount'] = parentReferalAmount;
    data['parentRemainingReferal'] = parentRemainingReferal;
    data['panStatus'] = panStatus;
    data['aadharStatus'] = aadharStatus;
    data['mobileNumberVerify'] = mobileNumberVerify;
    data['emailVerify'] = emailVerify;
    data['bankAccountStatus'] = bankAccountStatus;
    data['ifscCode'] = ifscCode;
    data['bankVerificationProofFile'] = bankVerificationProofFile;
    data['bankState'] = bankState;
    data['bankName'] = bankName;
    data['bankBranch'] = bankBranch;
    data['bankACNumber'] = bankACNumber;
    data['_id'] = sId;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['ref_id'] = refId;
    data['aadharVerifyStatus'] = aadharVerifyStatus;
    data['panVerifyStatus'] = panVerifyStatus;
    data['panName'] = panName;
    data['panNumber'] = panNumber;
    data['panImage'] = panImage;
    data['aadharImage1'] = aadharImage1;
    data['aadharImage2'] = aadharImage2;
    data['email'] = email;
    data['mobileNumber'] = mobileNumber;
    data['path'] = path;
    if (aadharDetails != null) {
      data['aadharDetails'] = aadharDetails!.toJson();
    }
    if (panDetails != null) {
      data['panDetails'] = panDetails!.toJson();
    }
    data['minimumWidrawAmount'] = minimumWidrawAmount;
    return data;
  }
}

class AadharDetails {
  String? name;
  String? address;
  String? status;
  String? careOf;
  String? dob;
  String? email;
  String? gender;
  String? mobileHash;
  String? aadharStatus;

  AadharDetails(
      {this.name,
        this.address,
        this.status,
        this.careOf,
        this.dob,
        this.email,
        this.gender,
        this.mobileHash,this.aadharStatus});

  AadharDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    address = json['address'];
    status = json['status'];
    careOf = json['care_of'];
    dob = json.containsKey('dob') ? json['dob'] : json['yob'];
    email = json['email'];
    gender = json['gender'];
    mobileHash = json['mobile_hash'];
    aadharStatus = json['aadharStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['address'] = address;
    data['status'] = status;
    data['care_of'] = careOf;
    data['dob'] = dob;
    data['email'] = email;
    data['gender'] = gender;
    data['mobile_hash'] = mobileHash;
    data['aadharStatus'] = aadharStatus;
    return data;
  }
}
class PanDetails {
  String? pan;
  String? type;
  dynamic referenceId;
  String? nameProvided;
  String? registeredName;
  String? fatherName;
  bool? valid;
  String? message;

  PanDetails(
      {this.pan,
        this.type,
        this.referenceId,
        this.nameProvided,
        this.registeredName,
        this.fatherName,
        this.valid,
        this.message});

  PanDetails.fromJson(Map<String, dynamic> json) {
    pan = json['pan'];
    type = json['type'];
    referenceId = json['reference_id'];
    nameProvided = json['name_provided'];
    registeredName = json['registered_name'];
    fatherName = json['father_name'];
    valid = json['valid'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pan'] = pan;
    data['type'] = type;
    data['reference_id'] = referenceId;
    data['name_provided'] = nameProvided;
    data['registered_name'] = registeredName;
    data['father_name'] = fatherName;
    data['valid'] = valid;
    data['message'] = message;
    return data;
  }
}