import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/calendar/reminders/reminders_datasource.dart';
import 'package:calendar_reminder/helpers/handling/error_handling.dart';
import 'package:calendar_reminder/infraestructure/models/models.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class RemindersDatasourceImpl implements RemindersDatasource {
  final Dio dio;

  RemindersDatasourceImpl({required this.dio});

  @override
  Future<ResponseApi<List<ReminderModelResponse>>> todayReminders() async {
    try {
      final remindersResponse = await dio.get('/reminders/today');

      final body = remindersResponse.data;
      final List<dynamic> reminders = body["data"] ?? [];
 

      final remindersModels = reminders
          .map(
            (reminder) => ReminderModelResponse.fromJson(
              reminder as Map<String, dynamic>,
            ),
          )
          .toList();

      

      return ResponseApi(data: remindersModels);
    } on DioException catch (e) {
     
      throw ErrorHandling.mapDioException(e);
    } on TypeError catch (_) {
    
      throw ErrorHandling.typeError();
    } on FormatException catch (e) {
      debugPrint("FORMAT: ${e.message}");
      throw ErrorHandling.typeError(details: e.message);
    }
  }
}
