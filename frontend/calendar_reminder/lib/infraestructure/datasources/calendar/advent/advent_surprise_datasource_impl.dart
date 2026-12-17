import 'package:dio/dio.dart';
import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/calendar/advent/advent_surprise_datasource.dart';
import 'package:calendar_reminder/helpers/handling/error_handling.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/advent_calendar_surprise_model_response.dart';
import 'package:flutter/material.dart';

class AdventSurpriseDatasourceImpl implements AdventSurpriseDatasource {
  final Dio dio;

  AdventSurpriseDatasourceImpl({required this.dio});

  @override
  Future<ResponseApi<List<AdventCalendarSurpriseModelResponse>>>
  unlockDaySurprise() async {
    try {
      final response = await dio.get("/calendar/advent");

      final dynamic body = response.data;
      final List<dynamic> dataAdvent = body["data"];

      final int? statusCode = response.statusCode;
      final String? message = body["message"];

      debugPrint("$dataAdvent");

      final List<AdventCalendarSurpriseModelResponse> adventModelList =
          dataAdvent
              .map((item) => AdventCalendarSurpriseModelResponse.fromJson(item))
              .toList();

      return ResponseApi(
        statusCode: statusCode,
        message: message,
        data: adventModelList,
      );
    } on DioException catch (e) {
      debugPrint("$e");
      throw ErrorHandling.mapDioException(e);
    } on TypeError catch (e, st) {
      debugPrint("$e $st");
      throw ErrorHandling.typeError();
    } on FormatException catch (e) {
      debugPrint("FORMAT: ${e.message}");
      throw ErrorHandling.typeError(details: e.message);
    }
  }
}
