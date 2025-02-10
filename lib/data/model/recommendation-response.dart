import 'user.model.dart';

class RecommendationResponse {
  List<Recommendations>? recommendations;
  Meta? meta;

  RecommendationResponse({this.recommendations, this.meta});

  RecommendationResponse.fromJson(Map<String, dynamic> json) {
    if (json['recommendations'] != null) {
      recommendations = <Recommendations>[];
      json['recommendations'].forEach((v) { recommendations!.add(new Recommendations.fromJson(v)); });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.recommendations != null) {
      data['recommendations'] = this.recommendations!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class Recommendations {
  String? id;
  String? name;
  String? gender;
  BasicDetails? basicDetails;
  AdvancedDetails? advancedDetails;
  MaterialPoints? materialPoints;

  Recommendations({this.id, this.name, this.gender, this.basicDetails, this.advancedDetails, this.materialPoints});

  Recommendations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    gender = json['gender'];
    basicDetails = json['basicDetails'] != null ? new BasicDetails.fromJson(json['basicDetails']) : null;
    advancedDetails = json['advancedDetails'] != null ? new AdvancedDetails.fromJson(json['advancedDetails']) : null;
    materialPoints = json['materialPoints'] != null ? new MaterialPoints.fromJson(json['materialPoints']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['gender'] = this.gender;
    if (this.basicDetails != null) {
      data['basicDetails'] = this.basicDetails!.toJson();
    }
    if (this.advancedDetails != null) {
      data['advancedDetails'] = this.advancedDetails!.toJson();
    }
    if (this.materialPoints != null) {
      data['materialPoints'] = this.materialPoints!.toJson();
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
  double? longitude;
  double? latitude;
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
    data['uploads'] = this.uploads;
    data['profileImage'] = this.profileImage;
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
  num? completion;
  List<String>? personalCharacteristics;
  num? height;
  num? weight;
  String? hairColor;
  String? eyeColor;
  String? bodyType;
  String? genotype;
  String? bloodGroup;
  String? skinTone;
  String? countryOfOrigin;
  String? stateOfOrigin;
  String? localGovArea;
  List<String>? languagesSpoken;
  String? maritalStatus;
  num? numChildren;
  String? createdAt;
  String? updatedAt;

  AdvancedDetails(
      {this.id,
        this.userId,
        this.completion,
        this.personalCharacteristics,
        this.height,
        this.weight,
        this.hairColor,
        this.eyeColor,
        this.bodyType,
        this.genotype,
        this.bloodGroup,
        this.skinTone,
        this.countryOfOrigin,
        this.stateOfOrigin,
        this.localGovArea,
        this.languagesSpoken,
        this.maritalStatus,
        this.numChildren,
        this.createdAt,
        this.updatedAt});

  AdvancedDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    completion = json['completion'];
    personalCharacteristics = json['personalCharacteristics'].cast<String>();
    height = json['height'];
    weight = json['weight'];
    hairColor = json['hairColor'];
    eyeColor = json['eyeColor'];
    bodyType = json['bodyType'];
    genotype = json['genotype'];
    bloodGroup = json['bloodGroup'];
    skinTone = json['skinTone'];
    countryOfOrigin = json['countryOfOrigin'];
    stateOfOrigin = json['stateOfOrigin'];
    localGovArea = json['localGovArea'];
    languagesSpoken = json['languagesSpoken'].cast<String>();
    maritalStatus = json['maritalStatus'];
    numChildren = json['numChildren'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['completion'] = this.completion;
    data['personalCharacteristics'] = this.personalCharacteristics;
    data['height'] = this.height;
    data['weight'] = this.weight;
    data['hairColor'] = this.hairColor;
    data['eyeColor'] = this.eyeColor;
    data['bodyType'] = this.bodyType;
    data['genotype'] = this.genotype;
    data['bloodGroup'] = this.bloodGroup;
    data['skinTone'] = this.skinTone;
    data['countryOfOrigin'] = this.countryOfOrigin;
    data['stateOfOrigin'] = this.stateOfOrigin;
    data['localGovArea'] = this.localGovArea;
    data['languagesSpoken'] = this.languagesSpoken;
    data['maritalStatus'] = this.maritalStatus;
    data['numChildren'] = this.numChildren;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}


class Meta {
  num? count;
  num? total;
  num? totalPages;
  num? page;
  num? limit;

  Meta({this.count, this.total, this.totalPages, this.page, this.limit});

  Meta.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    total = json['total'];
    totalPages = json['totalPages'];
    page = json['page'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['total'] = this.total;
    data['totalPages'] = this.totalPages;
    data['page'] = this.page;
    data['limit'] = this.limit;
    return data;
  }
}