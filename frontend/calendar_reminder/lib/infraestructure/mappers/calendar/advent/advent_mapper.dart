import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/infraestructure/mappers/calendar/advent/gift_mapper.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/advent_calendar_surprise_model_response.dart';

class AdventMapper {
  static AdventEntity adventCalendarToEntity(
    AdventCalendarSurpriseModelResponse modelResponse,
  ) => AdventEntity(
    idSurprise: modelResponse.idSurprise,
    day: modelResponse.day,
    message: modelResponse.message,
    title: modelResponse.title,
    isUnlock: modelResponse.isUnlock,
    isView: modelResponse.isView,
    isNotified: modelResponse.isNotified,
    gift: modelResponse.gift != null
        ? GiftMapper.gitftAdventToEntity(modelResponse.gift!)
        : null,
  );
}
