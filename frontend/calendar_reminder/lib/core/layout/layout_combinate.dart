class LayoutCombinate {
  final int width;
  final int height;

  const LayoutCombinate({required this.width, required this.height});

  static const List<List<LayoutCombinate>> layoutList = [
    [
      LayoutCombinate(width: 2, height: 2),
      LayoutCombinate(width: 1, height: 1),
      LayoutCombinate(width: 1, height: 1),
    ],

    [
      LayoutCombinate(width: 1, height: 1),
      LayoutCombinate(width: 2, height: 1),
    ],

    [
      LayoutCombinate(width: 1, height: 2),
      LayoutCombinate(width: 2, height: 2),
    ],
  ];

  static List<LayoutCombinate> flat(int count) {
    final result = <LayoutCombinate>[];
    var i = 0;
    while (result.length < count) {
      result.addAll(layoutList[i % layoutList.length]);
      i++;
    }
    return result.take(count).toList();
  }
}
