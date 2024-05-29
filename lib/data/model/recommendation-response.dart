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
  Null? advancedDetails;
  MaterialPoints? materialPoints;

  Recommendations({this.id, this.name, this.gender, this.basicDetails, this.advancedDetails, this.materialPoints});

  Recommendations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    gender = json['gender'];
    basicDetails = json['basicDetails'] != null ? new BasicDetails.fromJson(json['basicDetails']) : null;
    advancedDetails = json['advancedDetails'];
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
    data['advancedDetails'] = this.advancedDetails;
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
  int? preferredLocationRadius;
  List<String>? uploads;
  String? profileImage;
  String? profileAudio;
  String? prospect;
  String? religion;
  String? takeOnReligion;
  int? completion;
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

class Meta {
  int? count;
  int? total;
  int? totalPages;
  int? page;
  int? limit;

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