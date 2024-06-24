import 'recommendation-response.dart';

class User {
  String? id;
  String? email;
  String? phoneNumber;
  String? name;
  String? gender;
  int? profileVisibility;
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

class AdvancedDetails {
  String? id;
  String? userId;
  String? highestEducationLevel;
  String? school;
  String? drinks;
  String? smokes;
  String? likesPets;
  int? completion;
  String? createdAt;
  String? updatedAt;

  AdvancedDetails({this.id, this.userId, this.highestEducationLevel, this.school, this.drinks, this.smokes, this.likesPets, this.completion, this.createdAt, this.updatedAt});

  AdvancedDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    highestEducationLevel = json['highestEducationLevel'];
    school = json['school'];
    drinks = json['drinks'];
    smokes = json['smokes'];
    likesPets = json['likesPets'];
    completion = json['completion'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['highestEducationLevel'] = this.highestEducationLevel;
    data['school'] = this.school;
    data['drinks'] = this.drinks;
    data['smokes'] = this.smokes;
    data['likesPets'] = this.likesPets;
    data['completion'] = this.completion;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class MaterialPoints {
  String? id;
  String? userId;
  Breakdown? breakdown;
  int? total;
  String? createdAt;
  String? updatedAt;

  MaterialPoints({this.id, this.userId, this.breakdown, this.total, this.createdAt, this.updatedAt});

  MaterialPoints.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    breakdown = json['breakdown'] != null ? new Breakdown.fromJson(json['breakdown']) : null;
    total = json['total'];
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
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class GestureOverview {
  String? id;
  String? userId;
  Breakdown? breakdown;
  int? total;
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
  int? rose;
  int? wave;
  int? heart;

  Breakdown({this.rose, this.wave, this.heart});

  Breakdown.fromJson(Map<String, dynamic> json) {
    rose = json['rose'];
    wave = json['wave'];
    heart = json['heart'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rose'] = this.rose;
    data['wave'] = this.wave;
    data['heart'] = this.heart;
    return data;
  }
}