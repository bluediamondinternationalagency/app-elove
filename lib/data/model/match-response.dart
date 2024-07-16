import 'dart:convert';

import 'recommendation-response.dart';
import 'user.model.dart';

List<MatchResponse> getMatchDataListFromJson(String str) =>
    List<MatchResponse>.from(
        json.decode(str).map((x) => MatchResponse.fromJson(x)));

String getMatchResponseDataListToJson(List<MatchResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MatchResponse {
  String? id;
  String? initiatorId;
  String? matchId;
  String? modeOfInitiation;
  bool? dissolved;
  String? createdAt;
  String? updatedAt;
  Match? match;
  Match? initiator;

  MatchResponse(
      {this.id,
        this.initiatorId,
        this.matchId,
        this.modeOfInitiation,
        this.dissolved,
        this.createdAt,
        this.updatedAt,
        this.match,
        this.initiator});

  MatchResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    initiatorId = json['initiatorId'];
    matchId = json['matchId'];
    modeOfInitiation = json['modeOfInitiation'];
    dissolved = json['dissolved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    match = json['match'] != null ? new Match.fromJson(json['match']) : null;
    initiator = json['initiator'] != null
        ? new Match.fromJson(json['initiator'])
        : null;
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
    if (this.match != null) {
      data['match'] = this.match!.toJson();
    }
    if (this.initiator != null) {
      data['initiator'] = this.initiator!.toJson();
    }
    return data;
  }
}

class Match {
  String? id;
  String? name;
  BasicDetails? basicDetails;

  Match({this.id, this.name, this.basicDetails});

  Match.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    basicDetails = json['basicDetails'] != null
        ? new BasicDetails.fromJson(json['basicDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    if (this.basicDetails != null) {
      data['basicDetails'] = this.basicDetails!.toJson();
    }
    return data;
  }
}