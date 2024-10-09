import 'recommendation-response.dart';
import 'user.model.dart';

class GetFeedResponse {
  List<Questions>? questions;
  Meta? meta;

  GetFeedResponse({this.questions, this.meta});

  GetFeedResponse.fromJson(Map<String, dynamic> json) {
    if (json['questions'] != null) {
      questions = <Questions>[];
      json['questions'].forEach((v) {
        questions!.add(new Questions.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.questions != null) {
      data['questions'] = this.questions!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class Questions {
  String? id;
  String? content;
  String? state;
  bool? postedByAdmin;
  String? reviewerId;
  String? authorId;
  String? userId;
  String? createdAt;
  String? updatedAt;
  Count? cCount;
  User? author;

  Questions(
      {this.id,
        this.content,
        this.state,
        this.postedByAdmin,
        this.reviewerId,
        this.authorId,
        this.userId,
        this.createdAt,
        this.updatedAt,
        this.cCount,
        this.author});

  Questions.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    state = json['state'];
    postedByAdmin = json['postedByAdmin'];
    reviewerId = json['reviewerId'];
    authorId = json['authorId'];
    userId = json['userId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cCount = json['_count'] != null ? new Count.fromJson(json['_count']) : null;
    author =
    json['author'] != null ? new User.fromJson(json['author']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['content'] = this.content;
    data['state'] = this.state;
    data['postedByAdmin'] = this.postedByAdmin;
    data['reviewerId'] = this.reviewerId;
    data['authorId'] = this.authorId;
    data['userId'] = this.userId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.cCount != null) {
      data['_count'] = this.cCount!.toJson();
    }
    if (this.author != null) {
      data['author'] = this.author!.toJson();
    }
    return data;
  }
}

class Count {
  int? answers;

  Count({this.answers});

  Count.fromJson(Map<String, dynamic> json) {
    answers = json['answers'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['answers'] = this.answers;
    return data;
  }
}