import 'dart:convert';

import 'package:e_love_lounge/data/model/user.model.dart';

import 'recommendation-response.dart';

List<ReceivedMatchResponse> getReceivedMatchDataListFromJson(String str) =>
    List<ReceivedMatchResponse>.from(
        json.decode(str).map((x) => ReceivedMatchResponse.fromJson(x)));

class ReceivedMatchResponse {
  String? id;
  String? recipientId;
  String? senderId;
  bool? rejected;
  String? createdAt;
  String? updatedAt;
  User? sender;

  ReceivedMatchResponse(
      {this.id,
        this.recipientId,
        this.senderId,
        this.rejected,
        this.createdAt,
        this.updatedAt,
        this.sender});

  ReceivedMatchResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    recipientId = json['recipientId'];
    senderId = json['senderId'];
    rejected = json['rejected'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    sender =
    json['sender'] != null ? new User.fromJson(json['sender']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['recipientId'] = this.recipientId;
    data['senderId'] = this.senderId;
    data['rejected'] = this.rejected;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.sender != null) {
      data['sender'] = this.sender!.toJson();
    }
    return data;
  }
}