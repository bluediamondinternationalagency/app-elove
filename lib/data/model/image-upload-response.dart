class SingleUploadResponse {
  String? publicUrl;

  SingleUploadResponse({this.publicUrl});

  SingleUploadResponse.fromJson(Map<String, dynamic> json) {
    publicUrl = json['public_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['public_url'] = this.publicUrl;
    return data;
  }
}

class MultipleUploadResponse {
  String? s0;
  String? s1;
  String? s2;
  String? s3;
  String? s4;
  String? s5;
  String? s6;
  String? s7;
  String? s8;
  String? s9;

  MultipleUploadResponse({this.s0, this.s1});

  MultipleUploadResponse.fromJson(Map<String, dynamic> json) {
    s0 = json['0'];
    s1 = json['1'];
    s2 = json['2'];
    s3 = json['3'];
    s4 = json['4'];
    s5 = json['5'];
    s6 = json['6'];
    s7 = json['7'];
    s8 = json['8'];
    s9 = json['9'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['0'] = this.s0;
    data['1'] = this.s1;
    return data;
  }
}
