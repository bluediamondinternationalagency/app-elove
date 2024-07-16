import 'dart:convert';

List<GetChallengesResponse> getChallengesListFromJson(String str) =>
    List<GetChallengesResponse>.from(
        json.decode(str).map((x) => GetChallengesResponse.fromJson(x)));

class GetChallengesResponse {
  String? id;
  String? title;
  String? action;
  int? requiredActionCount;
  bool? active;
  String? type;
  String? endsBy;
  String? materialPointCategoryId;
  String? reward;
  String? createdAt;
  String? updatedAt;

  GetChallengesResponse(
      {this.id,
        this.title,
        this.action,
        this.requiredActionCount,
        this.active,
        this.type,
        this.endsBy,
        this.materialPointCategoryId,
        this.reward,
        this.createdAt,
        this.updatedAt});

  GetChallengesResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    action = json['action'];
    requiredActionCount = json['requiredActionCount'];
    active = json['active'];
    type = json['type'];
    endsBy = json['endsBy'];
    materialPointCategoryId = json['materialPointCategoryId'];
    reward = json['reward'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['action'] = this.action;
    data['requiredActionCount'] = this.requiredActionCount;
    data['active'] = this.active;
    data['type'] = this.type;
    data['endsBy'] = this.endsBy;
    data['materialPointCategoryId'] = this.materialPointCategoryId;
    data['reward'] = this.reward;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
