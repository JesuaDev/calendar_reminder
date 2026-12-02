import 'package:calendar_reminder/domain/entities/calendar/advent/gift_advent_entity.dart';

class AdventEntity {
  final String idSurprise;
  final int day;
  final String title;
  final String? message;
  final DateTime? dateUnlock;
  final bool isUnlock;
  final bool isView;
  final bool isNotified;
  final GiftAdventEntity? gift;

  AdventEntity({
    required this.idSurprise,
    required this.day,
    required this.title,
    this.message,
    this.dateUnlock,
    required this.isUnlock,
    required this.isView,
    required this.isNotified,
    this.gift,
  });
}
