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
  String? materialPointId;
  BasicDetails? basicDetails;
  AdvancedDetails? advancedDetails;
  MaterialPoints? materialPoints;
  GestureOverview? gestureOverview;

  User({this.id, this.email, this.phoneNumber, this.name, this.gender, this.profileVisibility, this.plan, this.deleted, this.phoneNumberVerified, this.emailVerified, this.createdAt, this.updatedAt, this.materialPointId, this.basicDetails, this.advancedDetails, this.materialPoints, this.gestureOverview});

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
    materialPointId = json['materialPointId'];
    basicDetails = json['basicDetails'] != null ? BasicDetails.fromJson(json['basicDetails']) : null;
    advancedDetails = json['advancedDetails'] != null ? AdvancedDetails.fromJson(json['advancedDetails']) : null;
    materialPoints = json['materialPoints'] != null ? MaterialPoints.fromJson(json['materialPoints']) : null;
    gestureOverview = json['gestureOverview'] != null ? GestureOverview.fromJson(json['gestureOverview']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['email'] = email;
    data['phoneNumber'] = phoneNumber;
    data['name'] = name;
    data['gender'] = gender;
    data['profileVisibility'] = profileVisibility;
    data['plan'] = plan;
    data['deleted'] = deleted;
    data['phoneNumberVerified'] = phoneNumberVerified;
    data['emailVerified'] = emailVerified;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['materialPointId'] = materialPointId;
    if (basicDetails != null) {
      data['basicDetails'] = basicDetails!.toJson();
    }
    if (advancedDetails != null) {
      data['advancedDetails'] = advancedDetails!.toJson();
    }
    if (materialPoints != null) {
      data['materialPoints'] = materialPoints!.toJson();
    }
    if (gestureOverview != null) {
      data['gestureOverview'] = gestureOverview!.toJson();
    }
    return data;
  }
}

class BasicDetails {
  String? id;
  String? userId;
  String? profession;
  String? dob;
  String? state;
  String? country;
  num? longitude;
  num? latitude;
  String? preferredAgeRange;
  num? preferredLocationRadius;
  List<String>? uploads;
  String? profileImage;
  String? profileAudio;
  String? prospect;
  String? religion;
  String? takeOnReligion;
  num? completion;
  String? createdAt;
  String? updatedAt;

  BasicDetails({this.id, this.userId, this.profession, this.dob, this.state, this.country, this.longitude, this.latitude, this.preferredAgeRange, this.preferredLocationRadius, this.uploads, this.profileImage, this.profileAudio, this.prospect, this.religion, this.takeOnReligion, this.completion, this.createdAt, this.updatedAt});

  BasicDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    profession = json['profession'];
    dob = json['dob'];
    state = json['state'];
    country = json['country'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    preferredAgeRange = json['preferredAgeRange'];
    preferredLocationRadius = json['preferredLocationRadius'];
    uploads = json['uploads'].cast<String>();
    profileImage = json['profileImage'];
    profileAudio = json['profileAudio'];
    prospect = json['prospect'];
    religion = json['religion'];
    takeOnReligion = json['takeOnReligion'];
    completion = json['completion'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    data['profession'] = profession;
    data['dob'] = dob;
    data['state'] = state;
    data['country'] = country;
    data['longitude'] = longitude;
    data['latitude'] = latitude;
    data['preferredAgeRange'] = preferredAgeRange;
    data['preferredLocationRadius'] = preferredLocationRadius;
    data['uploads'] = uploads;
    data['profileImage'] = profileImage;
    data['profileAudio'] = profileAudio;
    data['prospect'] = prospect;
    data['religion'] = religion;
    data['takeOnReligion'] = takeOnReligion;
    data['completion'] = completion;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    data['highestEducationLevel'] = highestEducationLevel;
    data['school'] = school;
    data['drinks'] = drinks;
    data['smokes'] = smokes;
    data['likesPets'] = likesPets;
    data['completion'] = completion;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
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
    breakdown = json['breakdown'] != null ? Breakdown.fromJson(json['breakdown']) : null;
    total = json['total'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    if (breakdown != null) {
      data['breakdown'] = breakdown!.toJson();
    }
    data['total'] = total;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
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
    breakdown = json['breakdown'] != null ? Breakdown.fromJson(json['breakdown']) : null;
    total = json['total'];
    lastReplenishDate = json['lastReplenishDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['userId'] = userId;
    if (breakdown != null) {
      data['breakdown'] = breakdown!.toJson();
    }
    data['total'] = total;
    data['lastReplenishDate'] = lastReplenishDate;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['rose'] = rose;
    data['wave'] = wave;
    data['heart'] = heart;
    return data;
  }
}