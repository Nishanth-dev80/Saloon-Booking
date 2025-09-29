class LoginModel {
    String status;
    String message;
    LoginData data;

    LoginModel({
        required this.status,
        required this.message,
        required this.data,
    });

    factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        status: json["status"] ?? "",
        message: json["message"] ?? "",
        data: json['data']== null ? LoginData(
          userId: 0 ,
           uId: "", 
           mobile: "",
            countryId: 0,
             roleId: 0,
              token: '') : LoginData.fromJson(json['data']),
    );
  
}

class LoginData {
    int userId; 
    String uId;
    String mobile;
    int countryId;
    int roleId;
    String token;

    LoginData({
        required this.userId,
        required this.uId,
        required this.mobile,
        required this.countryId,
        required this.roleId,
        required this.token,
    });

    factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
        userId: json["user_id"] ?? 0,
        uId: json["u_id"]?? '',
        mobile: json["mobile"]?? 0,
        countryId: json["country_id"]?? 0 ,
        roleId: json["role_id"]?? 0,
        token: json["token"]?? '',
    );

   
}
