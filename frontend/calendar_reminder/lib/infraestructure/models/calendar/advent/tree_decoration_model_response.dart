import 'package:calendar_reminder/infraestructure/models/calendar/advent/gift_model_response.dart';

class TreeDecorationModelResponse {
  final GiftModelResponse gift;
  final double x;
  final double y;
  final double scale;
  final double rotate;
  final bool isPlaced;

  TreeDecorationModelResponse({
    required this.gift,
    required this.x,
    required this.y,
    required this.scale,
    required this.rotate,
    required this.isPlaced,
  });

  factory TreeDecorationModelResponse.fromJson(Map<String, dynamic> json) =>
      TreeDecorationModelResponse(
        gift: GiftModelResponse.fromJson(json["gift"]),
        x: json["x"] ?? 0.0,
        y: json["y"] ?? 0.0,
        scale: json["scale"] ?? 0.0,
        rotate: json["rotate"] ?? 0.0,
        isPlaced: json["isPlaced"] ?? false,
      );

  Map<String, dynamic> toJson() => {
    "gift": gift.toJson(),
    "x": x,
    "y": y,
    "scale": scale,
    "rotate": rotate,
  };
}
