class UnMatchResponse {
  String? id;
  String? initiatorId;
  String? matchId;
  String? modeOfInitiation;
  bool? dissolved;
  String? createdAt;
  String? updatedAt;

  UnMatchResponse(
      {this.id,
        this.initiatorId,
        this.matchId,
        this.modeOfInitiation,
        this.dissolved,
        this.createdAt,
        this.updatedAt});

  UnMatchResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    initiatorId = json['initiatorId'];
    matchId = json['matchId'];
    modeOfInitiation = json['modeOfInitiation'];
    dissolved = json['dissolved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['initiatorId'] = this.initiatorId;
    data['matchId'] = this.matchId;
    data['modeOfInitiation'] = this.modeOfInitiation;
    data['dissolved'] = this.dissolved;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
