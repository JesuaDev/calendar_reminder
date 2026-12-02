import 'dart:math';

import 'package:animate_do/animate_do.dart';
import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:calendar_reminder/core/layout/layout_combinate.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class AdventCalendar extends StatelessWidget {
  static const String namePage = 'advent-calendar';

  const AdventCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BodyAdventCalendar());
  }
}

class BodyAdventCalendar extends StatefulWidget {
  const BodyAdventCalendar({super.key});

  @override
  State<BodyAdventCalendar> createState() => _BodyAdventCalendarState();
}

class _BodyAdventCalendarState extends State<BodyAdventCalendar> {
  @override
  Widget build(BuildContext context) {
    final String baseUrl = "assets/images/figures/";

    final List<String> backgroundsList = [
      "${baseUrl}background1.webp",
      "${baseUrl}background2.webp",
      "${baseUrl}background3.webp",
      "${baseUrl}background4.webp",
      "${baseUrl}background5.webp",
      "${baseUrl}background6.webp",
      "${baseUrl}background7.webp",
      "${baseUrl}background8.webp",
    ];

    return Column(
      children: [
        SizedBox(height: 60),

        Expanded(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 12, horizontal: 10),
            child: SingleChildScrollView(
              child: StaggeredGrid.count(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,

                children: List.generate(31, (index) {
                  final size = LayoutCombinate.flat(31);
                  final String url =
                      backgroundsList[Random().nextInt(backgroundsList.length)];

                  return StaggeredGridTile.count(
                    crossAxisCellCount: size[index].width,
                    mainAxisCellCount: size[index].height,
                    child: ContentItem(url: url, day: (index + 1).toString()),
                  );
                }),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ContentItem extends StatefulWidget {
  const ContentItem({super.key, required this.url, required this.day});

  final String url;
  final String day;

  @override
  State<ContentItem> createState() => _ContentItemState();
}

class _ContentItemState extends State<ContentItem> {
  AnimationController? animationController;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          animationController?.forward(from: 0);
        });
      },
      child: Swing(
        manualTrigger: true,
        animate: false,
        duration: const Duration(milliseconds: 500),
        controller: (c) => animationController = c,
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),

          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(20),
                  child: Image.asset(widget.url, fit: BoxFit.cover),
                ),
              ),

              Align(
                alignment: Alignment.center,
                child: Text(
                  widget.day,
                  style: context.textTheme.displayLarge?.copyWith(
                    color: context.themeColor.error,
                    fontSize: 70,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
