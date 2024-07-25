import 'dart:convert';

import 'user.model.dart';

List<NotificationResponse> getNotificationDataListFromJson(String str) =>
    List<NotificationResponse>.from(
        json.decode(str).map((x) => NotificationResponse.fromJson(x)));

class Notifications {
  List<NotificationResponse>? notifications;

  Notifications({this.notifications});

  Notifications.fromJson(Map<String, dynamic> json) {
    if (json['notifications'] != null) {
      notifications = <NotificationResponse>[];
      json['notifications'].forEach((v) {
        notifications!.add(NotificationResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.notifications != null) {
      data['notifications'] = this.notifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NotificationResponse {
  String? id;
  String? recipientId;
  String? title;
  String? body;
  Data? data;
  bool? viewed;
  String? type;
  String? createdAt;

  NotificationResponse({this.id, this.recipientId, this.title, this.body, this.data, this.viewed, this.type, this.createdAt});

  NotificationResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    recipientId = json['recipientId'];
    title = json['title'];
    body = json['body'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    viewed = json['viewed'];
    type = json['type'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['recipientId'] = this.recipientId;
    data['title'] = this.title;
    data['body'] = this.body;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['viewed'] = this.viewed;
    data['type'] = this.type;
    data['createdAt'] = this.createdAt;
    return data;
  }
}

class Data {
  User? recipient;
  User? sender;
  String? userId;
  String? type;

  Data({
    this.recipient,
    this.userId,
    this.type,
    this.sender,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    type = json['type'];
    recipient = json['recipient'] != null ? new User.fromJson(json['recipient']) : null;
    sender = json['sender'] != null ? new User.fromJson(json['sender']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.recipient != null) {
      data['recipient'] = this.recipient!.toJson();
    }
    if (this.sender != null) {
      data['sender'] = this.sender!.toJson();
    }
    data['userId'] = this.userId;
    data['type'] = this.type;
    return data;
  }
}

enum NotificationEntity {
  sent_gesture,
  received_gesture,
  sent_match_request,
  question_approved,
  received_match_request,
  rejected_match_request,
  purchased_rose,
  match
}

extension NotificationEntityExtension on NotificationEntity {
  String get value {
    switch (this) {
      case NotificationEntity.sent_gesture:
        return 'Sent Gesture';
      case NotificationEntity.received_gesture:
        return 'Received Gesture';
      case NotificationEntity.sent_match_request:
        return 'Sent Match Request';
      case NotificationEntity.received_match_request:
        return 'Received Match Request';
      case NotificationEntity.question_approved:
        return 'Question Approved';
      case NotificationEntity.rejected_match_request:
        return 'Rejected Match Request';
      case NotificationEntity.purchased_rose:
        return 'Purchased Rose';
      case NotificationEntity.match:
        return 'Match';
      default:
        return '';
    }
  }
}

NotificationEntity? notificationEntityFromString(String? str) {
  switch (str) {
    case 'sent_gesture':
      return NotificationEntity.sent_gesture;
    case 'received_gesture':
      return NotificationEntity.received_gesture;
    case 'sent_match_request':
      return NotificationEntity.sent_match_request;
    case 'received_match_request':
      return NotificationEntity.received_match_request;
    case 'rejected_match_request':
      return NotificationEntity.rejected_match_request;
    case 'purchased_rose':
      return NotificationEntity.purchased_rose;
    case 'match':
      return NotificationEntity.match;
    default:
      return null;
  }
}
