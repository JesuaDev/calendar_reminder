import 'dart:async';
import 'dart:math';
import 'package:calendar_reminder/presentation/shared/navigation/custom_navigation_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:calendar_reminder/helpers/format/date/format_date.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/state/response/advent/advent_state.dart';

import 'package:animate_do/animate_do.dart';
import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/presentation/provider/custom/pages/show_surprise_provider.dart';
import 'package:calendar_reminder/presentation/provider/features/auth/data/notifier/response/token_fcm_notifier.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/notifier/response/advent/advent_notifier_provider.dart';

import 'package:calendar_reminder/presentation/widgets/widgets.dart';
import 'package:calendar_reminder/core/layout/layout_combinate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class AdventCalendar extends StatelessWidget {
  static const String namePage = 'advent-calendar';

  const AdventCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BodyAdventCalendar());
  }
}

class BodyAdventCalendar extends ConsumerStatefulWidget {
  const BodyAdventCalendar({super.key});

  @override
  ConsumerState<BodyAdventCalendar> createState() => _BodyAdventCalendarState();
}

class _BodyAdventCalendarState extends ConsumerState<BodyAdventCalendar> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      if (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS) {
        ref.read(tokenFCMNotifierProvider.notifier).saveUpdateTokenFCM();
      }
      ref.read(adventNotifierProvider.notifier).getUnlockItemAdven();
    });
  }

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

    final listAdvent = ref.watch(adventNotifierProvider);
    final showSurprise = ref.watch(showSurpriseProvider);

    final Map<int, AdventEntity> mapDayResult = {
      for (final advent in listAdvent.itemsAdventCalendar!) advent.day: advent,
    };

    final Size size = MediaQuery.of(context).size;

    final TextStyle? textImportant = context.textTheme.bodyLarge?.copyWith(
      color: context.themeColor.onError,
      fontWeight: FontWeight.w800,
    );
    final TextStyle? text = context.textTheme.bodyLarge?.copyWith(
      color: Color(0xFF396000),
    );

    return listAdvent.isLoading!
        ? LoadingPage()
        : RefreshIndicator(
            onRefresh: () =>
                ref.read(adventNotifierProvider.notifier).getUnlockItemAdven(),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      SizedBox(height: 50),

                      ContentRemainingTime(),
                      SizedBox(height: 10),
                      ContentPrincipalMessage(
                        size: size,
                        textImportant: textImportant,
                        text: text,
                      ),

                      LayoutSurprises(
                        mapDayResult: mapDayResult,
                        listAdvent: listAdvent,
                        backgroundsList: backgroundsList,
                        ref: ref,
                      ),
                    ],
                  ),
                ),

                showSurprise.isShow!
                    ? Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        top: 0,
                        child: SurpriseModal(
                          size: size,
                          baseUrl: baseUrl,
                          showSurprise: showSurprise,
                          onCancelShow: (advent, show) => ref
                              .read(showSurpriseProvider.notifier)
                              .showSurprise(advent, false),
                        ),
                      )
                    : SizedBox.shrink(),



                CustomNavigationBar()
              ],
            ),
          );
  }
}

class ContentRemainingTime extends StatefulWidget {
  const ContentRemainingTime({super.key});

  @override
  State<ContentRemainingTime> createState() => _ContentRemainingTimeState();
}

class _ContentRemainingTimeState extends State<ContentRemainingTime> {
  final DateTime tomorrow = DateTime(
    2026,
    12,
    DateTime.now().day + 1,
    0,
    20,
    0,
  );
  late final Timer _timer;
  Duration remaining = Duration();

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        remaining = tomorrow.difference(DateTime.now());
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Siguiente sorpresa en: ",
          style: context.textTheme.titleMedium?.copyWith(
            color: Color(0xFF396000),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ItemRemainingTime(
              time: "${FormatDate.formatNumbersTime(remaining.inHours)} :",
              hint: 'Hora',
            ),
            SizedBox(width: 10),

            ItemRemainingTime(
              time:
                  "${FormatDate.formatNumbersTime(remaining.inMinutes % 60)} :",
              hint: "Min.",
            ),
            SizedBox(width: 10),
            ItemRemainingTime(
              time: FormatDate.formatNumbersTime(remaining.inSeconds % 60),
              hint: "Sec.",
            ),
          ],
        ),
      ],
    );
  }
}

class ItemRemainingTime extends StatelessWidget {
  const ItemRemainingTime({super.key, required this.time, required this.hint});

  final String time;
  final String hint;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          time,
          style: context.textTheme.displayLarge?.copyWith(
            color: context.themeColor.onError,
          ),
        ),

        Text(
          hint,
          style: context.textTheme.titleMedium?.copyWith(
            color: Color(0xFF396000),
          ),
        ),
      ],
    );
  }
}

class LayoutSurprises extends StatelessWidget {
  const LayoutSurprises({
    super.key,
    required this.mapDayResult,
    required this.listAdvent,
    required this.backgroundsList,
    required this.ref,
  });

  final Map<int, AdventEntity> mapDayResult;
  final AdventState listAdvent;
  final List<String> backgroundsList;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 10),
          child: StaggeredGrid.count(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,

            children: List.generate(31, (index) {
              final size = LayoutCombinate.flat(31);
              final String url =
                  backgroundsList[Random().nextInt(backgroundsList.length)];

              final advent = mapDayResult[index + 1];

              return StaggeredGridTile.count(
                crossAxisCellCount: size[index].width,
                mainAxisCellCount: size[index].height,
                child: ContentItem(
                  url: url,
                  advent: advent,
                  day: (index + 1).toString(),
                  isUnlock: advent?.isUnlock,
                  onShowSurprise: (AdventEntity advent, bool show) {
                    ref
                        .read(showSurpriseProvider.notifier)
                        .showSurprise(advent, show);
                  },
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class ContentPrincipalMessage extends StatelessWidget {
  const ContentPrincipalMessage({
    super.key,
    required this.size,
    required this.textImportant,
    required this.text,
  });

  final Size size;
  final TextStyle? textImportant;
  final TextStyle? text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width * .9,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: " Je t'aime ".toUpperCase(), style: textImportant),
            TextSpan(text: ",en cette,", style: text),
            TextSpan(text: " saison ".toUpperCase(), style: textImportant),
            TextSpan(text: "et je t'aimerai durant toutes les", style: text),
            TextSpan(text: " saisons ".toUpperCase(), style: textImportant),
            TextSpan(text: "qu'il nous reste à", style: text),
            TextSpan(text: " vivre. ".toUpperCase(), style: textImportant),
          ],
        ),
      ),
    );
  }
}



class ContentItem extends StatefulWidget {
  const ContentItem({
    super.key,
    required this.url,
    required this.day,
    required this.isUnlock,
    required this.onShowSurprise,
    this.advent,
  });

  final String url;
  final String day;
  final bool? isUnlock;
  final AdventEntity? advent;
  final Function(AdventEntity advent, bool show) onShowSurprise;

  @override
  State<ContentItem> createState() => _ContentItemState();
}

class _ContentItemState extends State<ContentItem> {
  AnimationController? animationController;
  AnimationController? animationControllerShakeX;

  bool ooopeen = false;
  double spread = 0;

  int currentTimer = 10;
  int milliseconds = 1200;
  Timer? _timer;

  void openAnimation() {
    currentTimer = 20;
    milliseconds = 1200;
    spread = 0;

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) return;

      setState(() {
        currentTimer--;
      });

      if (currentTimer <= 0 || milliseconds <= 100) {
        animationControllerShakeX?.stop();
        animationControllerShakeX?.reset();
        spread = 0;
        widget.onShowSurprise(widget.advent!, true);
        ooopeen = false;
        _timer?.cancel();
        return;
      }

      milliseconds = (milliseconds - 50).clamp(100, 1000);
      spread += 3;
      animationControllerShakeX?.duration = Duration(
        milliseconds: milliseconds,
      );
      animationControllerShakeX?.forward(from: 0.0);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();

    //!! = Poner a prueba si no da error al no tenerlo
    //  animationControllerShakeX?.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget child = Material(
      elevation: ooopeen ? 16 : 0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: ooopeen
              ? [
                  BoxShadow(
                    color: Color(0xFFCB3D).withValues(alpha: 0.85),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),

                  BoxShadow(
                    color: Color(0xFFCB3D).withValues(alpha: 0.55),
                    blurRadius: 28,
                    spreadRadius: 8,
                  ),
                ]
              : [],
        ),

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
    );

    return InkWell(
      onTap: () {
        setState(() {
          if (widget.isUnlock == null || widget.isUnlock == false) {
            animationController?.forward(from: 0);
            return;
          }

          ooopeen = true;
          openAnimation();
          Future.delayed(const Duration(milliseconds: 1200));
        });
      },
      child: ooopeen
          ? ShakeX(
              manualTrigger: true,
              animate: false,
              from: 5,
              curve: Curves.bounceIn,
              duration: Duration(milliseconds: 1200),
              controller: (controller) =>
                  animationControllerShakeX = controller,
              child: child,
            )
          : Swing(
              manualTrigger: true,
              animate: false,
              duration: const Duration(milliseconds: 500),
              controller: (c) => animationController = c,
              child: child,
            ),
    );
  }
}
