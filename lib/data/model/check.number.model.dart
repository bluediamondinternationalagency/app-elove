class NumberExistsResponse {
  bool? exists;

  NumberExistsResponse({this.exists});

  NumberExistsResponse.fromJson(Map<String, dynamic> json) {
    exists = json['exists'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['exists'] = this.exists;
    return data;
  }
}

class AdvanceOption {
  String? title;

  AdvanceOption({
    this.title
  });
}

