class SentMessageResponse {
  String? tempId;
  String? matchId;
  String? messageId;

  SentMessageResponse({this.tempId, this.matchId, this.messageId});

  SentMessageResponse.fromJson(Map<String, dynamic> json) {
    tempId = json['tempId'];
    matchId = json['matchId'];
    messageId = json['messageId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tempId'] = this.tempId;
    data['matchId'] = this.matchId;
    data['messageId'] = this.messageId;
    return data;
  }
}
