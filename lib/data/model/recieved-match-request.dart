import 'dart:convert';

import 'package:r4m/data/model/user.model.dart';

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
  Sender? sender;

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
    json['sender'] != null ? new Sender.fromJson(json['sender']) : null;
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

class Sender {
  String? name;
  BasicDetails? basicDetails;

  Sender({this.name, this.basicDetails});

  Sender.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    basicDetails = json['basicDetails'] != null
        ? new BasicDetails.fromJson(json['basicDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    if (this.basicDetails != null) {
      data['basicDetails'] = this.basicDetails!.toJson();
    }
    return data;
  }
}