class ChangeNumberReq {
  final String phoneNumber, countryCode;
  bool isResend;
  ChangeNumberReq({required this.phoneNumber, required this.countryCode,this.isResend=false});

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'countryCode': countryCode,
      'isResend': isResend?1:0,
    };
  }
}
