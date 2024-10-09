import 'recommendation-response.dart';
import 'user.model.dart';

class GetAnswerResponse {
  List<Answers>? answers;
  Meta? meta;

  GetAnswerResponse({this.answers, this.meta});

  GetAnswerResponse.fromJson(Map<String, dynamic> json) {
    if (json['answers'] != null) {
      answers = <Answers>[];
      json['answers'].forEach((v) {
        answers!.add(new Answers.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.answers != null) {
      data['answers'] = this.answers!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class Answers {
  String? id;
  String? content;
  String? authorId;
  String? questionId;
  String? createdAt;
  String? updatedAt;
  User? author;

  Answers(
      {this.id,
        this.content,
        this.authorId,
        this.questionId,
        this.createdAt,
        this.updatedAt,
        this.author});

  Answers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    authorId = json['authorId'];
    questionId = json['questionId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    author =
    json['author'] != null ? new User.fromJson(json['author']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['content'] = this.content;
    data['authorId'] = this.authorId;
    data['questionId'] = this.questionId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.author != null) {
      data['author'] = this.author!.toJson();
    }
    return data;
  }
}
