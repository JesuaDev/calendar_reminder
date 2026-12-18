import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/tree_decoration_entity.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/notifier/response/advent/advent_notifier_provider.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/notifier/response/advent/tree_decoration_provider.dart';
import 'package:calendar_reminder/presentation/shared/navigation/custom_navigation_bar.dart';
import 'package:calendar_reminder/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:calendar_reminder/domain/entities/calendar/advent/gift_advent_entity.dart';
import 'package:calendar_reminder/infraestructure/dtos/dtos.dart';

class TreeChristmasScreen extends ConsumerStatefulWidget {
  static const String namePage = 'tree_christsmas';

  const TreeChristmasScreen({super.key});

  @override
  ConsumerState<TreeChristmasScreen> createState() =>
      _TreeChristmasScreenState();
}

class _TreeChristmasScreenState extends ConsumerState<TreeChristmasScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(treeDecorationProvider);
    final adventState = ref.watch(adventNotifierProvider);

    final baseUrlImage = "assets/images/figures/";

    final gifts = (adventState.itemsAdventCalendar ?? [])
        .where((item) => item.isUnlock && item.gift != null)
        .map((item) => item.gift!)
        .toList();

    final placedDecorations = (state.decorations ?? [])
        .where((item) => item.isPlaced)
        .toList();

    final placedIds = placedDecorations.map((item) => item.gift.idGift).toSet();

    final availableGifts = gifts.where((gift) {
      return gift.typeGift == 'decorativo' &&
          gift.imageGift != null &&
          !placedIds.contains(gift.idGift);
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      'Nuestro arbolito de Navidad',
                      style: context.textTheme.displayLarge?.copyWith(
                        color: Color(0xFF396000),
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * .55,
                      width: double.infinity,
                      child: Center(
                        child: TreeCanvas(
                          treeImage: "${baseUrlImage}Arbol_navidad.png",
                          baseUrlImage: baseUrlImage,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    Text(
                      'Decoraciones disponibles',
                      style: context.textTheme.titleLarge?.copyWith(
                        color: context.themeColor.onError,
                      ),
                    ),

                    const SizedBox(height: 10),

                    AvailableDecorations(
                      gifts: availableGifts,
                      baseUrlImage: baseUrlImage,
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),

              CustomNavigationBar(),
            ],
          ),
        ),
      ),
    );
  }
}

class AvailableDecorations extends StatelessWidget {
  final List<GiftAdventEntity> gifts;
  final String baseUrlImage;

  const AvailableDecorations({
    super.key,
    required this.gifts,
    required this.baseUrlImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: gifts.isEmpty
          ? EmptyData(hint: 'No hay decoraciones disponibles')
          : ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              scrollDirection: Axis.horizontal,
              itemCount: gifts.length,
              separatorBuilder: (_, _) => const SizedBox(width: 15),
              itemBuilder: (context, index) {
                final gift = gifts[index];

                return Center(
                  child: DraggableDecoration(
                    key: ValueKey(gift.idGift),
                    gift: gift,
                    baseUrlImage: baseUrlImage,
                  ),
                );
              },
            ),
    );
  }
}

class DraggableDecoration extends StatelessWidget {
  final GiftAdventEntity gift;
  final String baseUrlImage;

  const DraggableDecoration({
    super.key,
    required this.gift,
    required this.baseUrlImage,
  });

  @override
  Widget build(BuildContext context) {
    final image = DecorationImageWidget(
      gift: gift,
      baseUrlImage: baseUrlImage,
      size: 55,
    );

    return Draggable<GiftAdventEntity>(
      data: gift,
      maxSimultaneousDrags: 1,
      dragAnchorStrategy: pointerDragAnchorStrategy,

      feedback: Transform.translate(
        offset: const Offset(-27.5, -27.5),
        child: image,
      ),

      childWhenDragging: Opacity(opacity: .25, child: image),

      child: image,
    );
  }
}

class TreeCanvas extends ConsumerStatefulWidget {
  final String treeImage;
  final String baseUrlImage;

  const TreeCanvas({
    super.key,
    required this.treeImage,
    required this.baseUrlImage,
  });

  @override
  ConsumerState<TreeCanvas> createState() => _TreeCanvasState();
}

class _TreeCanvasState extends ConsumerState<TreeCanvas> {
  final GlobalKey _treeKey = GlobalKey();

  Future<void> _onDecorationAccepted(
    DragTargetDetails<GiftAdventEntity> details,
  ) async {
    final renderObject = _treeKey.currentContext?.findRenderObject();

    if (renderObject is! RenderBox) return;

    final position = renderObject.globalToLocal(details.offset);

    final x = (position.dx / renderObject.size.width)
        .clamp(0.0, 1.0)
        .toDouble();

    final y = (position.dy / renderObject.size.height)
        .clamp(0.0, 1.0)
        .toDouble();

    await ref
        .read(treeDecorationProvider.notifier)
        .updateOrAddDecoration(
          TreeDecorationDtos(
            gift: details.data.idGift,
            x: x,
            y: y,
            isPlaced: true,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final decorations = ref.watch(
      treeDecorationProvider.select((state) => state.decorations),
    );

    final placedDecorations = (decorations ?? [])
        .where((item) => item.isPlaced)
        .toList();

    return AspectRatio(
      aspectRatio: 3 / 4,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final treeWidth = constraints.maxWidth;
          final treeHeight = constraints.maxHeight;

          return DragTarget<GiftAdventEntity>(
            onWillAcceptWithDetails: (details) {
              return details.data.typeGift == 'decorativo' &&
                  details.data.imageGift != null;
            },

            onAcceptWithDetails: _onDecorationAccepted,

            builder: (context, candidateData, rejectedData) {
              return Stack(
                key: _treeKey,
                fit: StackFit.expand,
                clipBehavior: Clip.hardEdge,
                children: [
                  Image.asset(widget.treeImage, fit: BoxFit.contain),

                  ...placedDecorations.map((decoration) {
                    return PlacedDecoration(
                      key: ValueKey(decoration.gift.idGift),
                      decoration: decoration,
                      baseUrlImage: widget.baseUrlImage,
                      treeWidth: treeWidth,
                      treeHeight: treeHeight,
                    );
                  }),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class PlacedDecoration extends ConsumerStatefulWidget {
  final TreeDecorationEntity decoration;
  final String baseUrlImage;
  final double treeWidth;
  final double treeHeight;

  const PlacedDecoration({
    super.key,
    required this.decoration,
    required this.baseUrlImage,
    required this.treeWidth,
    required this.treeHeight,
  });

  @override
  ConsumerState<PlacedDecoration> createState() => _PlacedDecorationState();
}

class _PlacedDecorationState extends ConsumerState<PlacedDecoration> {
  late double _x;
  late double _y;
  late double _scale;
  late double _rotate;

  late double _initialScale;
  late double _initialRotation;

  bool _isEditing = false;
  bool _isSaving = false;

  static const double _baseSize = 55;

  @override
  void initState() {
    super.initState();
    _syncDecoration();
  }

  @override
  void didUpdateWidget(covariant PlacedDecoration oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!_isEditing && !_isSaving) {
      _syncDecoration();
    }
  }

  void _syncDecoration() {
    _x = widget.decoration.x;
    _y = widget.decoration.y;
    _scale = widget.decoration.scale;
    _rotate = widget.decoration.rotate;
  }

  void _onScaleStart(ScaleStartDetails details) {
    if (_isSaving) return;

    _isEditing = true;
    _initialScale = _scale;
    _initialRotation = _rotate;
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    if (!_isEditing || _isSaving) return;

    setState(() {
      _x = (_x + details.focalPointDelta.dx / widget.treeWidth)
          .clamp(0.0, 1.0)
          .toDouble();

      _y = (_y + details.focalPointDelta.dy / widget.treeHeight)
          .clamp(0.0, 1.0)
          .toDouble();

      _scale = (_initialScale * details.scale).clamp(.5, 2.5).toDouble();

      _rotate = _initialRotation + details.rotation;
    });
  }

  Future<void> _saveDecoration({required bool isPlaced}) async {
    if (_isSaving) return;

    _isSaving = true;

    try {
      await ref
          .read(treeDecorationProvider.notifier)
          .updateOrAddDecoration(
            TreeDecorationDtos(
              gift: widget.decoration.gift.idGift,
              x: _x,
              y: _y,
              scale: _scale,
              rotate: _rotate,
              isPlaced: isPlaced,
            ),
          );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _syncDecoration();
        });
      }
    }
  }

  Future<void> _onScaleEnd(ScaleEndDetails details) async {
    if (!_isEditing) return;

    _isEditing = false;

    await _saveDecoration(isPlaced: true);
  }

  Future<void> _removeDecoration() async {
    if (_isEditing) return;

    await _saveDecoration(isPlaced: false);
  }

  @override
  Widget build(BuildContext context) {
    final size = _baseSize * _scale;

    return Positioned(
      left: _x * widget.treeWidth - size / 2,
      top: _y * widget.treeHeight - size / 2,
      width: size,
      height: size,

      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onScaleStart: _onScaleStart,
        onScaleUpdate: _onScaleUpdate,
        onScaleEnd: _onScaleEnd,
        onDoubleTap: _removeDecoration,

        child: Transform.rotate(
          angle: _rotate,
          child: DecorationImageWidget(
            gift: widget.decoration.gift,
            baseUrlImage: widget.baseUrlImage,
            size: size,
          ),
        ),
      ),
    );
  }
}

class DecorationImageWidget extends StatelessWidget {
  final GiftAdventEntity gift;
  final String baseUrlImage;
  final double size;

  const DecorationImageWidget({
    super.key,
    required this.gift,
    required this.baseUrlImage,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final image = gift.imageGift;

    if (image == null || image.isEmpty) {
      return SizedBox.square(dimension: size);
    }

    final url = image.startsWith('http') ? image : '$baseUrlImage$image';

    return SizedBox.square(
      dimension: size,
      child: Image.network(
        url,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.broken_image_outlined);
        },
      ),
    );
  }
}
