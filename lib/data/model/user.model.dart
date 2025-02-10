import 'recommendation-response.dart';

class User {
  String? id;
  String? email;
  String? phoneNumber;
  String? name;
  String? gender;
  num? profileVisibility;
  String? plan;
  bool? deleted;
  bool? phoneNumberVerified;
  bool? emailVerified;
  String? createdAt;
  String? updatedAt;
  BasicDetails? basicDetails;
  AdvancedDetails? advancedDetails;
  MaterialPoints? materialPoints;
  GestureOverview? gestureOverview;

  User({this.id, this.email, this.phoneNumber, this.name, this.gender, this.profileVisibility, this.plan, this.deleted, this.phoneNumberVerified, this.emailVerified, this.createdAt, this.updatedAt, this.basicDetails, this.advancedDetails, this.materialPoints, this.gestureOverview});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    name = json['name'];
    gender = json['gender'];
    profileVisibility = json['profileVisibility'];
    plan = json['plan'];
    deleted = json['deleted'];
    phoneNumberVerified = json['phoneNumberVerified'];
    emailVerified = json['emailVerified'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    basicDetails = json['basicDetails'] != null ? new BasicDetails.fromJson(json['basicDetails']) : null;
    advancedDetails = json['advancedDetails'] != null ? new AdvancedDetails.fromJson(json['advancedDetails']) : null;
    materialPoints = json['materialPoints'] != null ? new MaterialPoints.fromJson(json['materialPoints']) : null;
    gestureOverview = json['gestureOverview'] != null ? new GestureOverview.fromJson(json['gestureOverview']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['name'] = this.name;
    data['gender'] = this.gender;
    data['profileVisibility'] = this.profileVisibility;
    data['plan'] = this.plan;
    data['deleted'] = this.deleted;
    data['phoneNumberVerified'] = this.phoneNumberVerified;
    data['emailVerified'] = this.emailVerified;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.basicDetails != null) {
      data['basicDetails'] = this.basicDetails!.toJson();
    }
    if (this.advancedDetails != null) {
      data['advancedDetails'] = this.advancedDetails!.toJson();
    }
    if (this.materialPoints != null) {
      data['materialPoints'] = this.materialPoints!.toJson();
    }
    if (this.gestureOverview != null) {
      data['gestureOverview'] = this.gestureOverview!.toJson();
    }
    return data;
  }
}

class MaterialPoints {
  String? id;
  String? userId;
  // Breakdown? breakdown;
  num? total;
  String? createdAt;
  String? updatedAt;

  MaterialPoints({this.id, this.userId,
    // this.breakdown,
    this.total, this.createdAt, this.updatedAt});

  MaterialPoints.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    // breakdown = json['breakdown'] != null ? new Breakdown.fromJson(json['breakdown']) : null;
    total = json['total'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    // if (this.breakdown != null) {
    //   data['breakdown'] = this.breakdown!.toJson();
    // }
    data['total'] = this.total;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class GestureOverview {
  String? id;
  String? userId;
  Breakdown? breakdown;
  num? total;
  String? lastReplenishDate;
  String? createdAt;
  String? updatedAt;

  GestureOverview({this.id, this.userId, this.breakdown, this.total, this.lastReplenishDate, this.createdAt, this.updatedAt});

  GestureOverview.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    breakdown = json['breakdown'] != null ? new Breakdown.fromJson(json['breakdown']) : null;
    total = json['total'];
    lastReplenishDate = json['lastReplenishDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    if (this.breakdown != null) {
      data['breakdown'] = this.breakdown!.toJson();
    }
    data['total'] = this.total;
    data['lastReplenishDate'] = this.lastReplenishDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class Breakdown {
  num? rose;
  num? wave;
  num? heart;
  num? loving;
  num? charming;

  Breakdown({
    this.rose, this.wave,
    this.charming, this.loving,
    this.heart
  });

  Breakdown.fromJson(Map<String, dynamic> json) {
    rose = json['rose'];
    wave = json['wave'];
    heart = json['heart'];
    charming = json['charming'];
    loving = json['loving'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rose'] = this.rose;
    data['wave'] = this.wave;
    data['heart'] = this.heart;
    data['loving'] = this.loving;
    data['charming'] = this.charming;
    return data;
  }
}