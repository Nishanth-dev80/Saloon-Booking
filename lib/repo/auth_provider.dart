import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:groomglam/feautures/models/circle_categories_model.dart';
import 'package:groomglam/feautures/models/password_update_model';
import 'package:groomglam/feautures/models/reccomended_model.dart';
import 'package:groomglam/feautures/models/reset_password.dart';
import 'package:groomglam/feautures/models/verify_otp_model.dart';
import 'package:groomglam/repo/auth_repo.dart';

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
        userId: arg.$3,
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
    return response.data;
  }
  return [];
});

final recommendedProvider = FutureProvider.family<ReccomendedModel, int>((ref, page,
) async {
  return await AuthRepo.reccomendedRepo(page: page);
});

//shop image provider
final shopimgProvider = FutureProvider<dynamic>((ref) async {
  return await AuthRepo.shopimgRepo();
});


// final recommendedProvider = FutureProvider.family<List<ReccomendedData>, int>((ref, page) async {
//   final response = await AuthRepo.reccomendedRepo(page: page); // returns ReccomendedModel
//   return response.data; // return the list of ReccomendedData
// });
