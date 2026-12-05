import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/user/tokens/token_fcm_datasource.dart';
import 'package:calendar_reminder/helpers/handling/error_handling.dart';

class TokenFcmDatasourceImpl implements TokenFcmDatasource {
  final Dio dio;

  TokenFcmDatasourceImpl({required this.dio});

  @override
  Future<ResponseApi> toSaveUpdate({String? fcm, String? idUser}) async {
    try {
      final response = await dio.put(
        "/user/token-fcm",
        data: {"idUser": idUser, "fcm": fcm},
      );

      return ResponseApi(
        statusCode: response.statusCode,
        message: response.data["message"],
        data: [],
      );
    } on DioException catch (e) {
      debugPrint("Error Dio Exception $e");
      throw ErrorHandling.mapDioException(e);
    } on TypeError catch (_) {
      throw ErrorHandling.typeError();
    } on FormatException catch (e) {
      debugPrint("FORMAT: ${e.message}");
      throw ErrorHandling.typeError(details: e.message);
    }
  }
}
