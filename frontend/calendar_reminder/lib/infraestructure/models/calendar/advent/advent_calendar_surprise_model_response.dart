import 'package:calendar_reminder/infraestructure/models/calendar/advent/gift_model_response.dart';

class AdventCalendarSurpriseModelResponse {
  final String idSurprise;
  final int day;
  final String title;
  final String? message;
  final DateTime? dateUnlock;
  final bool isUnlock;
  final bool isView;
  final bool isNotified;
  final GiftModelResponse? gift;

  AdventCalendarSurpriseModelResponse({
    required this.day,
    required this.title,
    required this.message,
    required this.dateUnlock,
    required this.isUnlock,
    required this.isView,
    required this.isNotified,
    required this.gift,
    required this.idSurprise,
  });

  factory AdventCalendarSurpriseModelResponse.fromJson(
    Map<String, dynamic> json,
  ) => AdventCalendarSurpriseModelResponse(
    idSurprise: json["_id"],
    day: json["day"] ?? 0,
    title: json["title"] ?? '',
    message: json["message"] ?? ' ',
    dateUnlock: json["dateUnlock"] != null
        ? DateTime.parse(json["dateUnlock"])
        : DateTime.now(),
    isUnlock: json["isUnlock"],
    isView: json["isView"],
    isNotified: json["isNotified"],
    gift: json["gift"] != null
        ? GiftModelResponse.fromJson(json["gift"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "day": day,
    "title": title,
    "message": message,
    "dateUnlock": dateUnlock?.toIso8601String(),
    "isUnlock": isUnlock,
    "isView": isView,
    "isNotified": isNotified,
    "gift": gift?.toJson(),
  };
}
