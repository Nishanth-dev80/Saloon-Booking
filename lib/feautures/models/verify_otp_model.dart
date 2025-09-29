class VerifyOtpModel {
  String status;
  String message;
  VerifyOtpData data;

  VerifyOtpModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory VerifyOtpModel.fromJson(Map<String, dynamic> json) => VerifyOtpModel(
    status: json["status"] ?? '',
    message: json["message"] ?? '',
    data:
        json["data"] == null
            ? VerifyOtpData.fromJson({})
            : VerifyOtpData.fromJson(json["data"]),
  );
}

class VerifyOtpData {
  int userId;
  String userUId;
  int roleId;
  String token;

  VerifyOtpData({
    required this.userId,
    required this.userUId,
    required this.roleId,
    required this.token,
  });

  factory VerifyOtpData.fromJson(Map<String, dynamic> json) => VerifyOtpData(
    userId: json["user_id"] ?? 0,
    userUId: json["user_u_id"] ?? '',
    roleId: json["role_id"] ?? 0,
    token: json["token"] ?? '',
  );
}
