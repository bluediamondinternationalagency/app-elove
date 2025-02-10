import 'dart:convert';

import 'user.model.dart';

List<Leaderboard> getGetLeaderVoteListFromJson(String str) =>
    List<Leaderboard>.from(
        json.decode(str).map((x) => Leaderboard.fromJson(x)));

String getAllGetLeaderVoteResponseDataListToString(List<Leaderboard> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetLeaderVoteResponse {
  List<Leaderboard>? leaderboard;
  Meta? meta;

  GetLeaderVoteResponse({this.leaderboard, this.meta});

  GetLeaderVoteResponse.fromJson(Map<String, dynamic> json) {
    if (json['leaderboard'] != null) {
      leaderboard = <Leaderboard>[];
      json['leaderboard'].forEach((v) {
        leaderboard!.add(new Leaderboard.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.leaderboard != null) {
      data['leaderboard'] = this.leaderboard!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class Leaderboard {
  String? id;
  String? userId;
  String? challengeId;
  int? actionCount;
  bool? completed;
  bool? claimed;
  int? votes;
  String? createdAt;
  String? updatedAt;
  String? rank;
  User? user;

  Leaderboard(
      {this.id,
        this.userId,
        this.challengeId,
        this.actionCount,
        this.completed,
        this.claimed,
        this.votes,
        this.createdAt,
        this.updatedAt,
        this.rank,
        this.user,
      });

  Leaderboard.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    challengeId = json['challengeId'];
    actionCount = json['actionCount'];
    completed = json['completed'];
    claimed = json['claimed'];
    votes = json['votes'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    rank = json['rank'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userId'] = this.userId;
    data['challengeId'] = this.challengeId;
    data['actionCount'] = this.actionCount;
    data['completed'] = this.completed;
    data['claimed'] = this.claimed;
    data['votes'] = this.votes;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['rank'] = this.rank;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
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
