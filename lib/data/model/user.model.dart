class User {
  String? id;
  String? email;
  String? phoneNumber;
  String? name;
  String? gender;
  String? pin;
  int? profileVisibility;
  String? plan;
  dynamic password;
  String? createdAt;
  String? updatedAt;
  dynamic materialPointId;
  BasicDetails? basicDetails;
  AdvancedDetails? advancedDetails;
  dynamic materialPoints;
  GestureOverview? gestureOverview;

  User(
      {this.id,
        this.email,
        this.phoneNumber,
        this.name,
        this.gender,
        this.pin,
        this.profileVisibility,
        this.plan,
        this.password,
        this.createdAt,
        this.updatedAt,
        this.materialPointId,
        this.basicDetails,
        this.advancedDetails,
        this.materialPoints,
        this.gestureOverview});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    email = json['email'];
    phoneNumber = json['phoneNumber'];
    name = json['name'];
    gender = json['gender'];
    pin = json['pin'];
    profileVisibility = json['profileVisibility'];
    plan = json['plan'];
    password = json['password'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    materialPointId = json['materialPointId'];
    basicDetails = json['basicDetails'] != null
        ? new BasicDetails.fromJson(json['basicDetails'])
        : null;
    advancedDetails = json['advancedDetails'] != null
        ? new AdvancedDetails.fromJson(json['advancedDetails'])
        : null;
    materialPoints = json['materialPoints'];
    gestureOverview = json['gestureOverview'] != null
        ? new GestureOverview.fromJson(json['gestureOverview'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['email'] = this.email;
    data['phoneNumber'] = this.phoneNumber;
    data['name'] = this.name;
    data['gender'] = this.gender;
    data['pin'] = this.pin;
    data['profileVisibility'] = this.profileVisibility;
    data['plan'] = this.plan;
    data['password'] = this.password;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['materialPointId'] = this.materialPointId;
    if (this.basicDetails != null) {
      data['basicDetails'] = this.basicDetails!.toJson();
    }
    if (this.advancedDetails != null) {
      data['advancedDetails'] = this.advancedDetails!.toJson();
    }
    data['materialPoints'] = this.materialPoints;
    if (this.gestureOverview != null) {
      data['gestureOverview'] = this.gestureOverview!.toJson();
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
  int? longitude;
  double? latitude;
  String? preferredAgeRange;
  int? preferredLocationRadius;
  String? visibleAgeRange;
  int? visibleLocationRadius;
  List<String>? uploads;
  String? profileAudio;
  String? prospect;
  String? religion;
  String? takeOnReligion;
  int? completion;
  String? createdAt;
  String? updatedAt;

  BasicDetails(
      {this.id,
        this.userId,
        this.profession,
        this.dob,
        this.state,
        this.country,
        this.longitude,
        this.latitude,
        this.preferredAgeRange,
        this.preferredLocationRadius,
        this.visibleAgeRange,
        this.visibleLocationRadius,
        this.uploads,
        this.profileAudio,
        this.prospect,
        this.religion,
        this.takeOnReligion,
        this.completion,
        this.createdAt,
        this.updatedAt});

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
    visibleAgeRange = json['visibleAgeRange'];
    visibleLocationRadius = json['visibleLocationRadius'];
    uploads = json['uploads'].cast<String>();
    profileAudio = json['profileAudio'];
    prospect = json['prospect'];
    religion = json['religion'];
    takeOnReligion = json['takeOnReligion'];
    completion = json['completion'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['profession'] = this.profession;
    data['dob'] = this.dob;
    data['state'] = this.state;
    data['country'] = this.country;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['preferredAgeRange'] = this.preferredAgeRange;
    data['preferredLocationRadius'] = this.preferredLocationRadius;
    data['visibleAgeRange'] = this.visibleAgeRange;
    data['visibleLocationRadius'] = this.visibleLocationRadius;
    data['uploads'] = this.uploads;
    data['profileAudio'] = this.profileAudio;
    data['prospect'] = this.prospect;
    data['religion'] = this.religion;
    data['takeOnReligion'] = this.takeOnReligion;
    data['completion'] = this.completion;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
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
  Null? likesPets;
  int? completion;
  String? createdAt;
  String? updatedAt;

  AdvancedDetails(
      {this.id,
        this.userId,
        this.highestEducationLevel,
        this.school,
        this.drinks,
        this.smokes,
        this.likesPets,
        this.completion,
        this.createdAt,
        this.updatedAt});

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

class GestureOverview {
  String? id;
  String? userId;
  Breakdown? breakdown;
  int? total;
  String? lastReplenishDate;
  String? createdAt;
  String? updatedAt;

  GestureOverview(
      {this.id,
        this.userId,
        this.breakdown,
        this.total,
        this.lastReplenishDate,
        this.createdAt,
        this.updatedAt});

  GestureOverview.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    breakdown = json['breakdown'] != null
        ? new Breakdown.fromJson(json['breakdown'])
        : null;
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
