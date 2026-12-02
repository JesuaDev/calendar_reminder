import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/advent_calendar_surprise_model_response.dart';

abstract class AdventSurpriseDatasource {
  Future<ResponseApi<List<AdventCalendarSurpriseModelResponse>>>
  unlockDaySurprise();
}
