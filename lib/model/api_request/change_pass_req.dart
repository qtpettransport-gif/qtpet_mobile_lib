class ChangePassReq {
  final String currentPass, newPass;

  ChangePassReq({required this.currentPass, required this.newPass});

  Map<String, dynamic> toJson() {
    return {
      'currentPassword': currentPass,
      'newPassword': newPass,
    };
  }
}
