import 'package:calendar_reminder/core/api/response/error_response.dart';

class FcmState {
  final int? statusCode;
  final String? message;
  final ErrorEntity? error;

  FcmState({this.statusCode, this.message = '', this.error});

  FcmState copyWith({int? statusCode, String? message, ErrorEntity? error}) =>
      FcmState(
        statusCode: statusCode ?? this.statusCode,
        message: message ?? this.message,
        error: error ?? this.error,
      );
}
