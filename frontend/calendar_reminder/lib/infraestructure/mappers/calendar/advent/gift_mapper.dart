import 'package:calendar_reminder/domain/entities/calendar/advent/gift_advent_entity.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/gift_model_response.dart';

class GiftMapper {
  static GiftAdventEntity gitftAdventToEntity(
    GiftModelResponse modelResponse,
  ) => GiftAdventEntity(
    idGift: modelResponse.id,
    title: modelResponse.title,
    message: modelResponse.message,
    imageGift: modelResponse.imageGift,
    multimedia: modelResponse.multimedia,
    typeGift: modelResponse.typeGift,
  );
}
