class CreatePostResponse {
  String? id;
  String? content;
  String? state;
  bool? postedByAdmin;
  dynamic reviewerId;
  String? authorId;
  String? userId;
  String? createdAt;
  String? updatedAt;

  CreatePostResponse(
      {this.id,
        this.content,
        this.state,
        this.postedByAdmin,
        this.reviewerId,
        this.authorId,
        this.userId,
        this.createdAt,
        this.updatedAt});

  CreatePostResponse.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    content = json['content'];
    state = json['state'];
    postedByAdmin = json['postedByAdmin'];
    reviewerId = json['reviewerId'];
    authorId = json['authorId'];
    userId = json['userId'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    return data;
  }
}
