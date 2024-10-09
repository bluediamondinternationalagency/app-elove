class GetFilterResponse {
  String? id;
  String? userId;
  String? ageRange;
  String? heightRange;
  String? weightRange;
  String? maritalStatus;
  int? numChildren;
  String? stateOfOrigin;
  List<String>? personalityTraits;
  String? hairColor;
  String? eyeColor;
  String? genotype;
  String? bodyType;
  String? skinTone;
  String? mustSpeak;
  String? createdAt;
  String? updatedAt;

  GetFilterResponse(
      {this.id,
        this.userId,
        this.ageRange,
        this.heightRange,
        this.weightRange,
        this.maritalStatus,
        this.numChildren,
        this.stateOfOrigin,
        this.personalityTraits,
        this.hairColor,
        this.eyeColor,
        this.genotype,
        this.bodyType,
        this.skinTone,
        this.mustSpeak,
        this.createdAt,
        this.updatedAt});

  GetFilterResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    ageRange = json['ageRange'];
    heightRange = json['heightRange'];
    weightRange = json['weightRange'];
    maritalStatus = json['maritalStatus'];
    numChildren = json['numChildren'];
    stateOfOrigin = json['stateOfOrigin'];
    personalityTraits = json['personalityTraits'].cast<String>();
    hairColor = json['hairColor'];
    eyeColor = json['eyeColor'];
    genotype = json['genotype'];
    bodyType = json['bodyType'];
    skinTone = json['skinTone'];
    mustSpeak = json['mustSpeak'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['ageRange'] = this.ageRange;
    data['heightRange'] = this.heightRange;
    data['weightRange'] = this.weightRange;
    data['maritalStatus'] = this.maritalStatus;
    data['numChildren'] = this.numChildren;
    data['stateOfOrigin'] = this.stateOfOrigin;
    data['personalityTraits'] = this.personalityTraits;
    data['hairColor'] = this.hairColor;
    data['eyeColor'] = this.eyeColor;
    data['genotype'] = this.genotype;
    data['bodyType'] = this.bodyType;
    data['skinTone'] = this.skinTone;
    data['mustSpeak'] = this.mustSpeak;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
