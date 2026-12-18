class TreeDecorationDtos {
  final String? gift;
  final double? x;
  final double? y;
  final double? scale;
  final double? rotate;
  final bool? isPlaced;

  TreeDecorationDtos({
    this.gift,
    this.x,
    this.y,
    this.scale,
    this.rotate,
    this.isPlaced,
  });

  Map<String, dynamic> toJson() => {
    "gift": gift,
    "x": x,
    "y": y,
    "scale": scale,
    "rotate": rotate,
    "isPlaced": isPlaced,
  };
}
