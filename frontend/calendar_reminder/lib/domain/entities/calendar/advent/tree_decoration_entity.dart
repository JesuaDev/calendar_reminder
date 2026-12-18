import 'package:calendar_reminder/domain/entities/calendar/advent/gift_advent_entity.dart';

class TreeDecorationEntity {
  final GiftAdventEntity gift;
  final double x;
  final double y;
  final double scale;
  final double rotate;
  final bool isPlaced;

  TreeDecorationEntity({
    required this.gift,
    required this.x,
    required this.y,
    required this.scale,
    required this.rotate,
    required this.isPlaced,
  });
}
