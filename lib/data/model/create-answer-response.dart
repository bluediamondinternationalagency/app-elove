class CreateAnswerResponse {
  String? id;
  String? content;
  String? authorId;
  String? questionId;
  String? createdAt;
  String? updatedAt;

  CreateAnswerResponse(
      {this.id,
        this.content,
        this.authorId,
        this.questionId,
        this.createdAt,
        this.updatedAt});

  CreateAnswerResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    authorId = json['authorId'];
    questionId = json['questionId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['content'] = this.content;
    data['authorId'] = this.authorId;
    data['questionId'] = this.questionId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
