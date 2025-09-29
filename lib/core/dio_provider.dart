import 'dart:io';

import 'package:dio/dio.dart';
import 'package:groomglam/core/login_interceptor.dart';

import 'api_error.dart';


// live
String baseUrl = 'http://65.2.140.93/api';


Dio dio() {
  var dio = Dio(
    BaseOptions(
      validateStatus: (_) => true,
      baseUrl: baseUrl,
      connectTimeout: const Duration(
        seconds: 30,
      ),
      receiveTimeout: const Duration(
        seconds: 30,
      ),
    ),
  )..interceptors.add(LoggingInterceptor());
  return dio;
}

Future<T> run<T>({
  required Future<Response> Function() request,
  required T Function(dynamic) parse,
  T Function(dynamic)? errorParse,
}) async {
  try {
    final response = await request();
    switch (response.statusCode) {
      case 200:
        return parse(response.data);
      case 201:
        return parse(response.data);
      case 202:
        return parse(response.data);
      case 400:
        return errorParse != null ? errorParse(response.data) : parse(response.data);
      case 404:
        throw APIError.notFound();
      case 500:
        throw APIError.noInternetConnection();
      default:
        // throw APIError.unknown();
        return errorParse != null ? errorParse(response.data) : parse(response.data);
    }
  } on SocketException catch (_) {
    throw APIError.noInternetConnection();
  }
}

