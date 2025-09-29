class SendOtpModel {
  String status;
  bool isNewUser;
  String message;
  SendOtpData data;

  SendOtpModel({
    required this.status,
    required this.isNewUser,
    required this.message,
    required this.data,
  });

  factory SendOtpModel.fromJson(Map<String, dynamic> json) => SendOtpModel(
    status: json["status"] ?? '',
    isNewUser: json["is_new_user"] ?? false,
    message: json["message"] ?? '',
    data:
        json["data"] == null
            ? SendOtpData(
              countryId: 0,
              mobile: '',
              otp: 0,
              otpExp: DateTime.now(),
              userId: 0,
            )
            : SendOtpData.fromJson(json["data"]),
  );

  get otp => null;
}

class SendOtpData {
  int userId;
  String mobile;
  int countryId;
  int otp;
  DateTime otpExp;

  SendOtpData({
    required this.userId,
    required this.mobile,
    required this.countryId,
    required this.otp,  
    required this.otpExp,
  });

  factory SendOtpData.fromJson(Map<String, dynamic> json) => SendOtpData(
    userId: json["user_id"] ?? 0,
    mobile: json["mobile"] ?? '',
    countryId: json["country_id"] ?? 0,
    otp: json["otp"] ?? 0,
    otpExp:
        json["otp_exp"] == null
            ? DateTime.now()
            : DateTime.parse(json["otp_exp"]),
  );
}
