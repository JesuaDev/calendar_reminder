import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/entities/calendar/reminder/reminder_entity.dart';
import 'package:calendar_reminder/domain/repositories/calendar/reminder/reminder_repository.dart';
import 'package:calendar_reminder/infraestructure/datasources/calendar/reminder/reminders_datasource_impl.dart';
import 'package:calendar_reminder/infraestructure/mappers/calendar/reminder/reminder_mapper.dart';

class ReminderRepositoryImpl implements ReminderRepository {
  final RemindersDatasourceImpl datasource;

  ReminderRepositoryImpl({required this.datasource});

  @override
  Future<ResponseApi<List<ReminderEntity>>> getTodayReminders() async {
    final response = await datasource.todayReminders();

    return response.mapList(
      (data) => data.map(ReminderMapper.reminderToEntity).toList(),
    );
  }
}
