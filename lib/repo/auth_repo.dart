import 'package:groomglam/core/dio_provider.dart';
import 'package:groomglam/feautures/models/circle_categories_model.dart';
import 'package:groomglam/feautures/models/login_model.dart';
import 'package:groomglam/feautures/models/reccomended_model.dart';
import 'package:groomglam/feautures/models/reset_password.dart';
import 'package:groomglam/feautures/models/password_update_model';
import 'package:groomglam/feautures/models/shop_image_model.dart';
import 'package:groomglam/feautures/models/success_failed_model.dart';
import 'package:groomglam/feautures/models/verify_otp_model.dart';
import 'package:groomglam/confiq/app_endpoints.dart';

class AuthRepo {
  //* Send OTP
  static Future<SendOtpModel> sendOtpRepo({required String mobile}) {
    return run<SendOtpModel>(
      request: () => dio().post(AppEndpoints.sendOtp, data: {"mobile": mobile}),
      parse: (data) {
        return SendOtpModel.fromJson(data);
      },
    );
  }

  //* verify OTP
  static Future<VerifyOtpModel> verifyOtpRepo({
    required String mobile,
    required String otp,
  }) {
    return run<VerifyOtpModel>(
      request:
          () => dio().post(
            AppEndpoints.verifyOtp,

            data: {"mobile": mobile, "otp": otp},
          ),
      parse: (data) {
        return VerifyOtpModel.fromJson(data);
      },
    );
  }

  //update password
  static Future<PasswordUpdateModel> resetpasswordRepo({
    required String newPass,
    required String confirmPass,
    required int userId,
  }) {
    return run<PasswordUpdateModel>(
      request:
          () => dio().post(
            AppEndpoints.resetpass,
            data: {
              "newPassword": newPass,
              "confirmPassword": confirmPass,
              "user_id": userId,
            },
          ),
      parse: (data) {
        return PasswordUpdateModel.fromJson(data);
      },
    );
  }

  //login
  static Future<dynamic> loginRepo({
    required String mobile,
    required String password,
  }) {
    return run<dynamic>(
      request:
          () => dio().post(
            AppEndpoints.login,
            data: {"mobile": mobile, "password": password},
          ),
      parse: (data) {
        return LoginModel.fromJson(data);
      },
      errorParse: (error) {
        return SuccessFailedModel.fromJson(error);
      },
    );
  }

  //CircleCategories
  static Future<dynamic> categoriesRepo() {
    return run<dynamic>(
      request: () => dio().get(AppEndpoints.categories),
      parse: (data) {
        return CircleCategoriesModel.fromJson(data);
      },
      errorParse: (error) {
        return SuccessFailedModel.fromJson(error);
      },
    );
  }

  //Reccomended
  static Future<dynamic> reccomendedRepo({required int page}) {
    return run<dynamic>(
      request:
          () => dio().get(
            AppEndpoints.reccomended,
            queryParameters: {"page": page, "limit": 6},
          ),

      parse: (data) {
        return ReccomendedModel.fromJson(data);
      },
      errorParse: (error) {
        return SuccessFailedModel.fromJson(error);
      },
    );
  }

  //ShopImage
  static Future<dynamic> shopimgRepo() {
    return run<dynamic>(
      request: () => dio().get(AppEndpoints.shopimg),
      parse: (data) {
        return ShopImageModel.fromJson(data);
      },
      errorParse: (error) {
        return SuccessFailedModel.fromJson(error);
      },
    );
  }
}
