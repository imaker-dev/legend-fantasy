class UserDetailsModel {
  String? message;
  int? status;
  UserData? data;
  dynamic allowedBonus;
  Percentage? percentage;


  UserDetailsModel({this.message, this.status, this.data,this.percentage});

  UserDetailsModel.fromJson(Map<String, dynamic> json) {
    message = json.containsKey('message') ? json['message'] : '';
    status = json.containsKey('status') ? json['status'] : 0;
    allowedBonus = json.containsKey('allowedBonus') ? json['allowedBonus'] : '0';
    data = json.containsKey('data') && json['data'] != null
        ? UserData.fromJson(json['data'])
        : UserData();
    percentage = json['percentage'] != null
        ? Percentage.fromJson(json['percentage'])
        : Percentage();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    data['allowedBonus'] = allowedBonus;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    if (percentage != null) {
      data['percentage'] = percentage?.toJson();
    }
    return data;
  }
}

class Percentage {
  dynamic percentage;
  String? aadharImageExist;
  String? panImageExist;
  PercentageDetails? details;

  Percentage({this.percentage, this.details,this.aadharImageExist,this.panImageExist});

  Percentage.fromJson(Map<String, dynamic> json) {
    percentage =  json.containsKey('percentage')?json['percentage']:'0';
    panImageExist =  json.containsKey('panImageExist')?json['panImageExist']:'';
    aadharImageExist =  json.containsKey('aadharImageExist')?json['aadharImageExist']:'';
    details =
    json['details'] != null ? PercentageDetails.fromJson(json['details']) : PercentageDetails();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['percentage'] = percentage;
    if (details != null) {
      data['details'] = details!.toJson();
    }
    return data;
  }
}
class PercentageDetails {
  bool? aadhar;
  bool? pan;
  bool? dob;
  bool? gender;
  bool? bankVerify;
  bool? email;
  bool? mobileNumber;
  bool? aadharImage;
  bool? panImage;

  PercentageDetails(
      {this.aadhar,
        this.pan,
        this.dob,
        this.gender,
        this.bankVerify,
        this.email,
        this.mobileNumber,
        this.aadharImage,
        this.panImage,
      });

  PercentageDetails.fromJson(Map<String, dynamic> json) {
    aadhar = json.containsKey('aadhar')?json['aadhar']:false;
    pan = json.containsKey('pan')?json['pan']:false;
    dob =json.containsKey('dob')? json['dob']:false;
    gender = json.containsKey('gender')?json['gender']:false;
    bankVerify = json.containsKey('bankVerify')?json['bankVerify']:false;
    email = json.containsKey('email')?json['email']:false;
    mobileNumber = json.containsKey('mobileNumber')?json['mobileNumber']:false;
    aadharImage = json.containsKey('aadharImage')?json['aadharImage']:false;
    panImage = json.containsKey('panImage')?json['panImage']:false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['aadhar'] = aadhar;
    data['pan'] = pan;
    data['dob'] = dob;
    data['gender'] = gender;
    data['bankVerify'] = bankVerify;
    data['email'] = email;
    data['mobileNumber'] = mobileNumber;
    return data;
  }
}

class UserData {
  String? sId;
  String? fullName;
  String? email;
  String? mobileNumber;
  String? roles;
  String? referalCode;
  dynamic loginType;
  String? createdAt;
  String? updatedAt;
  dynamic otp;
  String? profilePhoto;
  dynamic dOB;
  String? gender;
  String? skillScore;
  String? username;
  String? chatId;
  bool? isAccepted;
  bool? requestIgnored;
  bool? chatExited;
  bool? chatExist;
  dynamic unreadNotificationCount;
  dynamic unreadChallengeCount;
  PermissionSettings? permissionSettings;
  AccountDetails? accountDetails;

  UserData({
    this.sId = '',
    this.fullName = '',
    this.email = '',
    this.mobileNumber = '',
    this.roles = '',
    this.referalCode = '',
    this.loginType = 0,
    this.createdAt = '',
    this.updatedAt = '',
    this.otp = '',
    this.profilePhoto = '',
    this.dOB,
    this.gender ='',
    this.skillScore ='',
    this.username,
    this.chatId,
    this.isAccepted,
    this.requestIgnored,
    this.chatExited,
    this.chatExist,
    this.unreadNotificationCount,
    this.unreadChallengeCount,
    this.permissionSettings,
    this.accountDetails,

  });

  UserData.fromJson(Map<String, dynamic> json) {
    sId = json.containsKey('_id') ? json['_id'] : '';
    fullName = json.containsKey('fullName') ? json['fullName'] : '';
    email = json.containsKey('email') ? json['email'] : '';
    mobileNumber = json.containsKey('mobileNumber') ? json['mobileNumber'] : '';
    roles = json.containsKey('role') ? json['role'] : '';
    referalCode = json.containsKey('referalCode') ? json['referalCode'] : '';
    loginType = json.containsKey('loginType') ? json['loginType'] : 0;
    createdAt = json.containsKey('createdAt') ? json['createdAt'] : '';
    updatedAt = json.containsKey('updatedAt') ? json['updatedAt'] : '';
    otp = json.containsKey('otp') ? json['otp'] : '';
    profilePhoto = json.containsKey('profilePhoto') ? json['profilePhoto'] : '';
    dOB = json.containsKey('DOB') ? json['DOB'] : '';
    gender =json.containsKey('gender') ? json['gender'] : '';
    skillScore =json.containsKey('skillScore') ? json['skillScore'] : '0';
    username =json.containsKey('username') ? json['username'] : '';
    chatId =json.containsKey('chatId') ? json['chatId'] : '';
    isAccepted =json.containsKey('isAccepted') ? json['isAccepted'] : false;
    requestIgnored =json.containsKey('requestIgnored') ? json['requestIgnored'] : false;
    chatExited =json.containsKey('chatExited') ? json['chatExited'] : false;
    chatExist =json.containsKey('chatExist') ? json['chatExist'] : false;
    unreadChallengeCount =json.containsKey('unreadChallengeCount') ? json['unreadChallengeCount'] : 0;
    unreadNotificationCount =json.containsKey('unreadNotificationCount') ? json['unreadNotificationCount'] : 0;
    permissionSettings = json['permissionSettings'] != null
        ? PermissionSettings.fromJson(json['permissionSettings'])
        : PermissionSettings();
    accountDetails = json['accountDetails'] != null
        ? AccountDetails.fromJson(json['accountDetails'])
        : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['fullName'] = fullName;
    data['email'] = email;
    data['mobileNumber'] = mobileNumber;
    data['role'] = roles;
    data['referalCode'] = referalCode;
    data['loginType'] = loginType;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['otp'] = otp;
    data['profilePhoto'] = profilePhoto;
    data['DOB'] = dOB;
    data['gender'] = gender;
    data['skillScore'] = skillScore;
    data['username'] = username;
    data['chatId'] = chatId;
    data['chatExited'] = chatExited;
    data['requestIgnored'] = requestIgnored;
    data['isAccepted'] = isAccepted;
    data['chatExist'] = chatExist;
    data['unreadNotificationCount'] = unreadNotificationCount;
    data['unreadChallengeCount'] = unreadChallengeCount;
    if (permissionSettings != null) {
      data['permissionSettings'] = permissionSettings!.toJson();
    }
    if (accountDetails != null) {
      data['accountDetails'] = accountDetails!.toJson();
    }
    return data;
  }
}
class CashFreeStatus {
  String? bankUploadDate;
  bool? bankStatus;
  String? bankString;
  String? aadharUploadDate;
  bool? aadharStatus;
  String? aadharString;
  bool? panStatus;
  String? panString;
  String? panUploadDate;

  CashFreeStatus(
      {this.bankUploadDate,
        this.bankStatus,
        this.bankString,
        this.aadharUploadDate,
        this.aadharStatus,
        this.aadharString,
        this.panStatus,
        this.panString,
        this.panUploadDate});

  CashFreeStatus.fromJson(Map<String, dynamic> json) {
    bankUploadDate = json['bankUploadDate'];
    bankStatus = json['bankStatus'];
    bankString = json['bankString'];
    aadharUploadDate = json['aadharUploadDate'];
    aadharStatus = json['aadharStatus'];
    aadharString = json['aadharString'];
    panStatus = json['panStatus'];
    panString = json['panString'];
    panUploadDate = json['panUploadDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['bankUploadDate'] = bankUploadDate;
    data['bankStatus'] = bankStatus;
    data['bankString'] = bankString;
    data['aadharUploadDate'] = aadharUploadDate;
    data['aadharStatus'] = aadharStatus;
    data['aadharString'] = aadharString;
    data['panStatus'] = panStatus;
    data['panString'] = panString;
    data['panUploadDate'] = panUploadDate;
    return data;
  }
}
class PermissionSettings {
  bool? discoverable;
  bool? smsNotification;
  bool? whatsApp;
  bool? profileFullName;
  bool? showPreviousTeams;
  bool? showContestJoined;
  bool? allowChats;
  bool? allowChallenges;

  PermissionSettings(
      {this.discoverable,
        this.smsNotification,
        this.whatsApp,
        this.profileFullName,
        this.showPreviousTeams,
        this.showContestJoined,
        this.allowChats,
        this.allowChallenges});

  PermissionSettings.fromJson(Map<String, dynamic> json) {
    discoverable = json['discoverable'];
    smsNotification = json['smsNotification'];
    whatsApp = json['whatsApp'];
    profileFullName = json['profileFullName'];
    showPreviousTeams = json['showPreviousTeams'];
    showContestJoined = json['showContestJoined'];
    allowChats = json['allowChats'];
    allowChallenges = json['allowChallenges'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['discoverable'] = discoverable;
    data['smsNotification'] = smsNotification;
    data['whatsApp'] = whatsApp;
    data['profileFullName'] = profileFullName;
    data['showPreviousTeams'] = showPreviousTeams;
    data['showContestJoined'] = showContestJoined;
    data['allowChats'] = allowChats;
    data['allowChallenges'] = allowChallenges;
    return data;
  }
}

class AccountDetails {
  String? sId;
  String? userId;
  dynamic deposit;
  dynamic withdraw;
  dynamic bonus;
  dynamic balance;
  String? panStatus;
  String? createdAt;
  String? updatedAt;
  dynamic legendCoins;
  dynamic parentReferalAmount;
  dynamic parentRemainingReferal;
  dynamic referedTime;
  dynamic totalRefered;
  String? aadharStatus;
  bool? aadharImageStatus;
  bool? panImageStatus;
  String? panDOB;
  String? panImage;
  String? panName;
  String? panNumber;
  dynamic eligibleWithdraw;
  dynamic bankACNumber;
  String? bankBranch;
  String? bankName;
  String? bankState;
  String? bankVerificationProofFile;
  String? ifscCode;
  String? bankAccountStatus;
  AadharDetails? aadharDetails;
  String? aadharName;
  bool? aadharVerifyStatus;
  PanDetails? panDetails;
  bool? panVerifyStatus;
  String? aadharImage1;
  String? aadharImage2;
  String? aadharNumber;
  bool? emailVerify;
  bool? mobileNumberVerify;
  dynamic referedAmount;
  dynamic remainingReferalAmount;
  CashFreeStatus? cashFreeStatus;
  String? aadharManualStatus;
  String? panManualStatus;

  AccountDetails(
      {this.sId,
        this.userId,
        this.deposit,
        this.withdraw,
        this.bonus,
        this.balance,
        this.panStatus,
        this.createdAt,
        this.updatedAt,
        this.legendCoins,
        this.parentReferalAmount,
        this.parentRemainingReferal,
        this.referedTime,
        this.totalRefered,
        this.aadharStatus,
        this.panDOB,
        this.panImage,
        this.panName,
        this.panNumber,
        this.eligibleWithdraw,
        this.bankACNumber,
        this.bankBranch,
        this.bankName,
        this.bankState,
        this.bankVerificationProofFile,
        this.ifscCode,
        this.bankAccountStatus,
        this.aadharDetails,
        this.aadharName,
        this.aadharVerifyStatus,
        this.panDetails,
        this.panVerifyStatus,
        this.aadharImage1,
        this.aadharImage2,
        this.aadharNumber,
        this.emailVerify,
        this.mobileNumberVerify,
        this.referedAmount,
        this.remainingReferalAmount,
        this.aadharImageStatus,
        this.panImageStatus,
        this.cashFreeStatus,
      this.aadharManualStatus,
      this.panManualStatus});

  AccountDetails.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userId = json['userId'];
    deposit = json['deposit'];
    withdraw = json['withdraw'];
    bonus =json.containsKey('bonus')? json['bonus']:'0';
    balance = json['balance'];
    panStatus = json['panStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    legendCoins = json['legendCoins'];
    parentReferalAmount = json['parentReferalAmount'];
    parentRemainingReferal = json['parentRemainingReferal'];
    referedTime = json['referedTime'];
    totalRefered = json['totalRefered'];
    aadharStatus = json['aadharStatus'];
    panDOB = json['panDOB'];
    panImage = json['panImage'];
    panName = json['panName'];
    panNumber = json['panNumber'];
    eligibleWithdraw = json['eligibleWithdraw'];
    bankACNumber = json['bankACNumber'];
    bankBranch = json['bankBranch'];
    bankName = json['bankName'];
    bankState = json['bankState'];
    bankVerificationProofFile = json['bankVerificationProofFile'];
    ifscCode = json['ifscCode'];
    bankAccountStatus = json['bankAccountStatus'];
    aadharDetails = json['aadharDetails'] != null
        ? AadharDetails.fromJson(json['aadharDetails'])
        : null;
    aadharName = json['aadharName'];
    aadharVerifyStatus = json['aadharVerifyStatus'];
    panDetails = json['panDetails'] != null
        ? PanDetails.fromJson(json['panDetails'])
        : null;
    panVerifyStatus = json['panVerifyStatus'];
    aadharImage1 = json['aadharImage1'];
    aadharImage2 = json['aadharImage2'];
    aadharNumber = json['aadharNumber'];
    emailVerify = json['emailVerify'];
    mobileNumberVerify = json['mobileNumberVerify'];
    referedAmount = json['referedAmount'];
    remainingReferalAmount = json['remainingReferalAmount'];
    aadharImageStatus = json['aadharImageStatus'];
    panImageStatus = json['panImageStatus'];
    cashFreeStatus = json['cashFreeStatus'] != null
        ?  CashFreeStatus.fromJson(json['cashFreeStatus'])
        : null;
    aadharManualStatus = json['aadharManualStatus'];
    panManualStatus = json['panManualStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['userId'] = userId;
    data['deposit'] = deposit;
    data['withdraw'] = withdraw;
    data['bonus'] = bonus;
    data['balance'] = balance;
    data['panStatus'] = panStatus;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['legendCoins'] = legendCoins;
    data['parentReferalAmount'] = parentReferalAmount;
    data['parentRemainingReferal'] = parentRemainingReferal;
    data['referedTime'] = referedTime;
    data['totalRefered'] = totalRefered;
    data['aadharStatus'] = aadharStatus;
    data['panDOB'] = panDOB;
    data['panImage'] = panImage;
    data['panName'] = panName;
    data['panNumber'] = panNumber;
    data['eligibleWithdraw'] = eligibleWithdraw;
    data['bankACNumber'] = bankACNumber;
    data['bankBranch'] = bankBranch;
    data['bankName'] = bankName;
    data['bankState'] = bankState;
    data['bankVerificationProofFile'] = bankVerificationProofFile;
    data['ifscCode'] = ifscCode;
    data['bankAccountStatus'] = bankAccountStatus;
    if (aadharDetails != null) {
      data['aadharDetails'] = aadharDetails!.toJson();
    }
    data['aadharName'] = aadharName;
    data['aadharVerifyStatus'] = aadharVerifyStatus;
    if (panDetails != null) {
      data['panDetails'] = panDetails!.toJson();
    }
    data['panVerifyStatus'] = panVerifyStatus;
    data['aadharImage1'] = aadharImage1;
    data['aadharImage2'] = aadharImage2;
    data['aadharNumber'] = aadharNumber;
    data['emailVerify'] = emailVerify;
    data['mobileNumberVerify'] = mobileNumberVerify;
    data['referedAmount'] = referedAmount;
    data['remainingReferalAmount'] = remainingReferalAmount;
    data['aadharImageStatus'] = aadharImageStatus;
    data['panImageStatus'] = panImageStatus;
    if (cashFreeStatus != null) {
      data['cashFreeStatus'] = cashFreeStatus!.toJson();
    }
    data['aadharManualStatus'] = aadharManualStatus;
    data['panManualStatus'] = panManualStatus;

    return data;
  }
}

class AadharDetails {
  String? name;
  String? yob;
  String? gender;
  String? uid;
  String? state;
  String? pincode;
  String? address;
  bool? valid;
  String? status;
  String? referenceId;
  String? verificationId;
  String? message;

  AadharDetails(
      {this.name,
        this.yob,
        this.gender,
        this.uid,
        this.state,
        this.pincode,
        this.address,
        this.valid,
        this.status,
        this.referenceId,
        this.verificationId,
        this.message});

  AadharDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    yob = json['yob'];
    gender = json['gender'];
    uid = json['uid'];
    state = json['state'];
    pincode = json['pincode'];
    address = json['address'];
    valid = json['valid'];
    status = json['status'];
    referenceId = json['reference_id'];
    verificationId = json['verification_id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['yob'] = yob;
    data['gender'] = gender;
    data['uid'] = uid;
    data['state'] = state;
    data['pincode'] = pincode;
    data['address'] = address;
    data['valid'] = valid;
    data['status'] = status;
    data['reference_id'] = referenceId;
    data['verification_id'] = verificationId;
    data['message'] = message;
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