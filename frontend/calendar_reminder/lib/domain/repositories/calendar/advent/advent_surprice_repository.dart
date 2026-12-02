import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
 

abstract class AdventSurpriceRepository {
  Future<ResponseApi<List<AdventEntity>>> unlockDaySurprise();
}
