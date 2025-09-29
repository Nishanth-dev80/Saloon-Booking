import 'dart:developer';
import 'package:flutter/foundation.dart';

enum LogType { normal, request, response, error }

void kLog(dynamic message, {LogType logType = LogType.normal}) {
  if (kDebugMode) {
    String colorCode = _getColorCode(logType);
    log('\x1B[$colorCode$message\x1B[0m');
  }
}

String _getColorCode(LogType logType) {
  switch (logType) {
    case LogType.request:
      return '33m';
    case LogType.response:
      return '32m';
    case LogType.error:
      return '31m';
    default:
      return '';
  }
}