class GiftAdventEntity {
  final String idGift;
  final String title;
  final String? message;
  final String? imageGift;
  final String? multimedia; 
  final String typeGift;

  GiftAdventEntity({
    required this.idGift,
    required this.title,
    this.message,
    this.imageGift,
    required this.typeGift,
    this.multimedia,
  });
}
