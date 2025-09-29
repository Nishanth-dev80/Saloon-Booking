import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:groomglam/confiq/app_assets.dart';
import 'package:groomglam/confiq/app_endpoints.dart';
import 'package:groomglam/confiq/app_routes.dart';
import 'package:groomglam/confiq/logs.dart';
import 'package:groomglam/utils/sharedpref_local.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    String token = AppSharedPrefs.getString(AppSharedKeys.token);
    if (token.isNotEmpty && options.path != AppEndpoints.sendOtp) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    kLog(
      'REQUEST[${options.method}] => ${options.path}\n'
      'HEADERS : ${options.headers}\n'
      'PARAMS : ${options.queryParameters}\n'
      'BODY : ${options.data is FormData ? getFormData(options.data) : options.data}\n',
      logType: LogType.request,
    );

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) async {
    if (response.statusCode == 401) {
      await AppSharedPrefs.clearSharedData();
      await showDialog(
        context: navigatorKey.currentContext!,
        barrierDismissible: false,
        builder: (context) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(AppAssets.error),
                    const SizedBox(height: 16),
                    const Text(
                      'Your account was deactivated by the admin. Kindly contact support.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          AppRoutes.login,
                          (route) => false,
                        );
                      },
                      child: const Text('Back to Login'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
      Navigator.pushNamedAndRemoveUntil(
        navigatorKey.currentContext!,
        AppRoutes.login,
        (route) => false,
      );
    }

    kLog(
      'RESPONSE[${response.statusCode}] => ${response.requestOptions.path}\nRESPONSE : ${response.data}',
      logType:
          (response.statusCode! > 199 && response.statusCode! < 300)
              ? LogType.response
              : LogType.error,
    );

    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    kLog(
      'ERROR[${err.response?.statusCode}] => ${err.requestOptions.path}',
      logType: LogType.error,
    );
    return super.onError(err, handler);
  }
}

// Helper function for FormData logging
Map<String, String> getFormData(dynamic data) {
  FormData data0 = data as FormData;
  Map<String, String> valueString = {};
  for (var val in data0.fields) {
    valueString[val.key] = val.value;
  }
  return valueString;
}
