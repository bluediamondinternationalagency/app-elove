import 'dart:convert';

import 'get-vote-response.dart';

List<GetLeaderBoardResponse> getGetLeaderBoardListFromJson(String str) =>
    List<GetLeaderBoardResponse>.from(
        json.decode(str).map((x) => GetLeaderBoardResponse.fromJson(x)));

class GetLeaderBoardResponse {
  String? id;
  String? title;
  dynamic action;
  int? requiredActionCount;
  bool? active;
  String? type;
  String? endsBy;
  String? image;
  dynamic materialPointCategoryId;
  String? reward;
  String? createdAt;
  String? updatedAt;
  List<Leaderboard>? votes;

  GetLeaderBoardResponse(
      {this.id,
        this.title,
        this.action,
        this.requiredActionCount,
        this.active,
        this.image,
        this.type,
        this.endsBy,
        this.materialPointCategoryId,
        this.reward,
        this.createdAt,
        this.updatedAt,
        this.votes,
      });

  GetLeaderBoardResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    action = json['action'];
    requiredActionCount = json['requiredActionCount'];
    active = json['active'];
    type = json['type'];
    image = json['image'];
    endsBy = json['endsBy'];
    materialPointCategoryId = json['materialPointCategoryId'];
    reward = json['reward'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['votes'] != null) {
      votes = <Leaderboard>[];
      json['packs'].forEach((v) {
        votes!.add(Leaderboard.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['action'] = this.action;
    data['requiredActionCount'] = this.requiredActionCount;
    data['active'] = this.active;
    data['type'] = this.type;
    data['image'] = this.image;
    data['endsBy'] = this.endsBy;
    data['materialPointCategoryId'] = this.materialPointCategoryId;
    data['reward'] = this.reward;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.votes != null) {
      data['packs'] = this.votes!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  void updateVotes({List<Leaderboard>? vote}) {
    votes = vote;
  }
}
