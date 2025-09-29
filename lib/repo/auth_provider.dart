import 'package:groomglam/core/dio_provider.dart';
import 'package:groomglam/feautures/models/circle_categories_model.dart';
import 'package:groomglam/feautures/models/login_model.dart';
import 'package:groomglam/feautures/models/reccomended_model.dart';
import 'package:groomglam/feautures/models/reset_password.dart';
import 'package:groomglam/feautures/models/password_update_model';
import 'package:groomglam/feautures/models/shop_image_model.dart';
import 'package:groomglam/feautures/models/success_failed_model.dart';
import 'package:groomglam/feautures/models/verify_otp_model.dart';
import 'package:riverpod/riverpod.dart';
import '../confiq/app_endpoints.dart';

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

//*  send OTP provider
final sendOtpProvider = FutureProvider.autoDispose.family<SendOtpModel, String>(
  (ref, mobile) async {
    return await AuthRepo.sendOtpRepo(mobile: mobile);
  },
);
//*  verify OTP provider
final verifyOtpprovider = FutureProvider.autoDispose
    .family<VerifyOtpModel, (String, String)>((ref, arg) async {
      return await AuthRepo.verifyOtpRepo(mobile: arg.$1, otp: arg.$2);
    });
//* reset password provider
final resetPasswordProvider = FutureProvider.autoDispose
    .family<PasswordUpdateModel, (String, String, int)>((ref, arg) async {
      return await AuthRepo.resetpasswordRepo(
        newPass: arg.$1,
        confirmPass: arg.$2,
        userId: arg.$3
      );
    });
//login provider
final loginProvider = FutureProvider.autoDispose
    .family<dynamic, (String, String)>((ref, arg) async {
      return await AuthRepo.loginRepo(mobile: arg.$1, password: arg.$2);
    });



// Categories Provider
final categoriesProvider = FutureProvider<List<CircleData>>((ref) async {

    final response = await AuthRepo.categoriesRepo();
    if (response is CircleCategoriesModel) {
      

    }
    return [];
  } 
 
);

// Recommended Provider
final recommendedProvider = FutureProvider<List<ReccomendedData>>((ref) async {
  
    final response = await AuthRepo.reccomendedRepo(page: 1);
    if (response is ReccomendedModel) {
      return response.items ?? [];
    }
    return [];
  }  
   
    
  
);



//shop image provider
final shopimgProvider = FutureProvider<dynamic>((ref) async {
  return await AuthRepo.shopimgRepo();
});
