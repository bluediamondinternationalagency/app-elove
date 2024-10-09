import 'dart:convert';

List<GetChallengesResponse> getChallengesListFromJson(String str) =>
    List<GetChallengesResponse>.from(
        json.decode(str).map((x) => GetChallengesResponse.fromJson(x)));

// class GetChallengesResponse {
//   String? id;
//   String? userId;
//   String? challengeId;
//   int? actionCount;
//   bool? completed;
//   bool? claimed;
//   String? createdAt;
//   Challenge? challenge;
//
//   GetChallengesResponse(
//       {this.id,
//         this.userId,
//         this.challengeId,
//         this.actionCount,
//         this.completed,
//         this.claimed,
//         this.createdAt,
//         this.challenge});
//
//   GetChallengesResponse.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     userId = json['userId'];
//     challengeId = json['challengeId'];
//     actionCount = json['actionCount'];
//     completed = json['completed'];
//     claimed = json['claimed'];
//     createdAt = json['createdAt'];
//     challenge = json['challenge'] != null
//         ? new Challenge.fromJson(json['challenge'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['userId'] = this.userId;
//     data['challengeId'] = this.challengeId;
//     data['actionCount'] = this.actionCount;
//     data['completed'] = this.completed;
//     data['claimed'] = this.claimed;
//     data['createdAt'] = this.createdAt;
//     if (this.challenge != null) {
//       data['challenge'] = this.challenge!.toJson();
//     }
//     return data;
//   }
// }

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

