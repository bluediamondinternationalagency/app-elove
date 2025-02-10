import 'dart:convert';

List<GetChatResponse> getGetChatResponseDataListFromJson(String str) =>
    List<GetChatResponse>.from(
        json.decode(str).map((x) => GetChatResponse.fromJson(x)));

String getChatResponseDataListToJson(List<GetChatResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

List<ChatResponse> getAllChatResponseDataListFromJson(String str) =>
    List<ChatResponse>.from(
        json.decode(str).map((x) => ChatResponse.fromJson(x)));

String getAllChatResponseDataListToJson(List<ChatResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ChatResponse {
  List<GetChatResponse>? chats;
  String? matchId;

  ChatResponse(
      {
        this.chats,
        this.matchId,
      });

  ChatResponse.fromJson(Map<String, dynamic> json) {
    if (json['chats'] != null) {
      chats = <GetChatResponse>[];
      json['chats'].forEach((v) { chats!.add(GetChatResponse.fromJson(v)); });
    }
    matchId = json['matchId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.chats != null) {
      data['chats'] = this.chats!.map((v) => v.toJson()).toList();
    }
    data['matchId'] = this.matchId;
    return data;
  }
}

class GetChatResponse {
  Content? content;
  String? tempId;
  String? sId;
  bool? received;
  bool? viewed;
  String? senderId;
  String? recipientId;
  String? chatId;
  String? matchId;
  num? timestamp;
  String? type;
  int? iV;

  GetChatResponse(
      {this.content,
        this.sId,
        this.tempId,
        this.received,
        this.viewed,
        this.senderId,
        this.recipientId,
        this.chatId,
        this.matchId,
        this.timestamp,
        this.type,
        this.iV});

  GetChatResponse.fromJson(Map<String, dynamic> json) {
    content =
    json['content'] != null ? new Content.fromJson(json['content']) : null;
    sId = json['_id'];
    tempId = json['tempId'];
    received = json['received'];
    viewed = json['viewed'];
    senderId = json['senderId'];
    recipientId = json['recipientId'];
    chatId = json['chatId'];
    matchId = json['matchId'];
    timestamp = json['timestamp'];
    type = json['type'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.content != null) {
      data['content'] = this.content!.toJson();
    }
    data['_id'] = this.sId;
    data['tempId'] = this.tempId;
    data['received'] = this.received;
    data['viewed'] = this.viewed;
    data['senderId'] = this.senderId;
    data['recipientId'] = this.recipientId;
    data['chatId'] = this.chatId;
    data['matchId'] = this.matchId;
    data['timestamp'] = this.timestamp;
    data['type'] = this.type;
    data['__v'] = this.iV;
    return data;
  }
}

class Content {
  String? message;

  Content({this.message});

  Content.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    return data;
  }
}
