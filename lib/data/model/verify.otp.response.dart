class VerifyOtpResponse {
  String? otpToken;

  VerifyOtpResponse({this.otpToken});

  VerifyOtpResponse.fromJson(Map<String, dynamic> json) {
    otpToken = json['otpToken'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['otpToken'] = this.otpToken;
    return data;
  }
}
