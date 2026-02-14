class RewardShopModel {
  String? message;
  int? status;
  List<Data>? data;
  RewardData? rewardData;
  MyRewardData? myRewardData;

  RewardShopModel(
      {this.message, this.status, this.data, this.rewardData,this.myRewardData});

  RewardShopModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    rewardData = json['rewardData'] != null ? RewardData.fromJson(json['rewardData']) : null;
    myRewardData = json['myRewardData'] != null
        ? MyRewardData.fromJson(json['myRewardData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (rewardData != null) {
      data['rewardData'] = rewardData!.toJson();
    }
    if (myRewardData != null) {
      data['myRewardData'] = myRewardData!.toJson();
    }
    return data;
  }
}

class Data {
  String? categoryName;
  String? categoryDescription;
  List<CategoryData>? data;


  Data({this.categoryName, this.categoryDescription, this.data});

  Data.fromJson(Map<String, dynamic> json) {
    categoryName = json['categoryName'];
    categoryDescription = json['categoryDescription'];
    if (json['data'] != null) {
      data = <CategoryData>[];
      json['data'].forEach((v) {
        data!.add(CategoryData.fromJson(v));
      });
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['categoryName'] = categoryName;
    data['categoryDescription'] = categoryDescription;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }

    return data;
  }
}

class CategoryData {
  String? sId;
  // String? productId;
  // String? userId;
  // String? claimType;
  dynamic productlegendCoins;
  // bool? status;
  // int? redeemTime;
  // String? createdAt;
  // String? updatedAt;
  // int? iV;
  String? productName;
  String? productImage;
  // int? productPrice;
  // String? productStatus;
  // int? productStock;
  String? productDescription;
  String? productShortDescription;
  String? productCategory;
  String? expiryDate;
  // int? claimRequest;
  // int? claimApproved;
  // int? claimRejected;
  // String? createdBy;
  // String? categoryDescription;
  // String? startDate;
  dynamic maxRedemptionsPerUser;
  dynamic contestJoinLimit;
  dynamic claimCount;
  dynamic maxDicountAmount;
  dynamic maxParticipants;

  CategoryData(
      {this.sId,
        // this.productId,
        // this.userId,
        // this.claimType,
        this.productlegendCoins,
        // this.status,
        // this.redeemTime,
        // this.createdAt,
        // this.updatedAt,
        // this.iV,
        this.productName,
        this.productImage,
        // this.productPrice,
        // this.productStatus,
        // this.productStock,
        this.productDescription,
        this.productShortDescription,
        this.productCategory,
        this.expiryDate,
        // this.claimRequest,
        // this.claimApproved,
        // this.claimRejected,
        // this.createdBy,
        // this.categoryDescription,
        // this.startDate,
        this.maxRedemptionsPerUser,
        this.contestJoinLimit,
        this.claimCount,
        this.maxDicountAmount,  this.maxParticipants
      });

  CategoryData.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    // productId = json['productId'];
    // userId = json['userId'];
    // claimType = json['claimType'];
    productlegendCoins = json['productlegendCoins'];
    // status = json['status'];
    // redeemTime = json['redeemTime'];
    // createdAt = json['createdAt'];
    // updatedAt = json['updatedAt'];
    // iV = json['__v'];
    productName = json['productName'];
    productImage = json['productImage'];
    // productPrice = json['productPrice'];
    // productStatus = json['productStatus'];
    // productStock = json['productStock'];
    productDescription = json['productDescription'];
    productShortDescription = json['productShortDescription'];
    productCategory = json['productCategory'];
    expiryDate = json['expiryDate'];
    // claimRequest = json['claimRequest'];
    // claimApproved = json['claimApproved'];
    // claimRejected = json['claimRejected'];
    // createdBy = json['createdBy'];
    // categoryDescription = json['categoryDescription'];
    // startDate = json['startDate'];
    maxRedemptionsPerUser = json['maxRedemptionsPerUser'];
    contestJoinLimit = json['contestJoinLimit'];
    claimCount = json['claimCount'];
    maxDicountAmount = json['maxDicountAmount'];
    maxParticipants = json['maxParticipants'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    // data['productId'] = productId;
    // data['userId'] = userId;
    // data['claimType'] = claimType;
    data['productlegendCoins'] = productlegendCoins;
    // data['status'] = status;
    // data['redeemTime'] = redeemTime;
    // data['createdAt'] = createdAt;
    // data['updatedAt'] = updatedAt;
    // data['__v'] = iV;
    data['productName'] = productName;
    data['productImage'] = productImage;
    // data['productPrice'] = productPrice;
    // data['productStatus'] = productStatus;
    // data['productStock'] = productStock;
    data['productDescription'] = productDescription;
    data['productShortDescription'] = productShortDescription;
    data['productCategory'] = productCategory;
    data['expiryDate'] = expiryDate;
    // data['claimRequest'] = claimRequest;
    // data['claimApproved'] = claimApproved;
    // data['claimRejected'] = claimRejected;
    // data['createdBy'] = createdBy;
    // data['categoryDescription'] = categoryDescription;
    // data['startDate'] = startDate;
    data['maxRedemptionsPerUser'] = maxRedemptionsPerUser;
    data['contestJoinLimit'] = contestJoinLimit;
    data['claimCount'] = claimCount;
    data['maxDicountAmount'] = maxDicountAmount;
    data['maxParticipants'] = maxParticipants;
    return data;
  }
}

class RewardData {
  dynamic legendCoins;

  RewardData({this.legendCoins});

  RewardData.fromJson(Map<String, dynamic> json) {
    legendCoins = json['legendCoins'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['legendCoins'] = legendCoins;
    return data;
  }
}
class MyRewardData {
  List<Data>? active;
  List<Data>? inactive;

  MyRewardData({this.active, this.inactive});

  MyRewardData.fromJson(Map<String, dynamic> json) {
    if (json['active'] != null) {
      active = <Data>[];
      json['active'].forEach((v) {
        active!.add( Data.fromJson(v));
      });
    }
    if (json['inactive'] != null) {
      inactive = <Data>[];
      json['inactive'].forEach((v) {
        inactive!.add( Data.fromJson(v));
      });
    }
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (active != null) {
      data['active'] = active!.map((v) => v.toJson()).toList();
    }
    if (inactive != null) {
      data['inactive'] = inactive!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

