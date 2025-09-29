import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException("Connection Timeout");
      case DioExceptionType.sendTimeout:
        return ApiException("Send Timeout");
      case DioExceptionType.receiveTimeout:
        return ApiException("Receive Timeout");
      case DioExceptionType.badResponse:
        return ApiException(
            "Invalid Status Code: ${error.response?.statusCode}");
      case DioExceptionType.cancel:
        return ApiException("Request Cancelled");
      case DioExceptionType.unknown:
        return ApiException("No Internet Connection");
      default:
        return ApiException("Unexpected Error");
    }
  }

  @override
  String toString() => message;
}
