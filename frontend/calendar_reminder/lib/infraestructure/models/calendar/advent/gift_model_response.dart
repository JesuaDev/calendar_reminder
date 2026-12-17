class GiftModelResponse {
  final String id;
  final String title;
  final String? message;
  final String? imageGift;
  final String typeGift;
  final String multimedia;

  GiftModelResponse({
    required this.id,
    required this.title,
    required this.message,
    required this.imageGift,
    required this.typeGift,
    required this.multimedia,
  });

  factory GiftModelResponse.fromJson(Map<String, dynamic> json) =>
      GiftModelResponse(
        id: json["_id"],
        title: json["title"] ?? ' ',
        message: json["message"] ?? ' ',
        imageGift: json["imageGift"] ?? '',
        typeGift: json["typeGift"] ?? '',
        multimedia: json["multimedia"] ?? '',
      );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "title": title,
    "message": message,
    "imageGift": imageGift,
    "typeGift": typeGift,
    "multimedia": multimedia
  };
}
