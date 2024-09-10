import 'dart:convert';

import 'recommendation-response.dart';
import 'user.model.dart';

List<SentMatchResponse> getSentMatchDataListFromJson(String str) =>
    List<SentMatchResponse>.from(
        json.decode(str).map((x) => SentMatchResponse.fromJson(x)));

class SentMatchResponse {
  String? id;
  String? recipientId;
  String? senderId;
  bool? rejected;
  String? createdAt;
  String? updatedAt;
  User? recipient;

  SentMatchResponse(
      {this.id,
        this.recipientId,
        this.senderId,
        this.rejected,
        this.createdAt,
        this.updatedAt,
        this.recipient});

  SentMatchResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    recipientId = json['recipientId'];
    senderId = json['senderId'];
    rejected = json['rejected'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    recipient = json['recipient'] != null
        ? new User.fromJson(json['recipient'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['recipientId'] = this.recipientId;
    data['senderId'] = this.senderId;
    data['rejected'] = this.rejected;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.recipient != null) {
      data['recipient'] = this.recipient!.toJson();
    }
    return data;
  }
}
