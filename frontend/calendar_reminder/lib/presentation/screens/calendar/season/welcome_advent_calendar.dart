import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/presentation/screens/calendar/season/advent_calendar.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WelcomeAdventCalendar extends StatelessWidget {
  static const namePage = 'welcome-advent';

  const WelcomeAdventCalendar({super.key});

  @override
  Widget build(BuildContext context) {
    final String baseUrl = "assets/images/figures/";
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: BodyWelcomeAdventCalendar(size: size, baseUrl: baseUrl),
    );
  }
}

class BodyWelcomeAdventCalendar extends StatelessWidget {
  const BodyWelcomeAdventCalendar({
    super.key,
    required this.size,
    required this.baseUrl,
  });

  final Size size;
  final String baseUrl;

  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [ContentPagePresentation(size: size, baseUrl: baseUrl)],
    );
  }
}

class ContentPagePresentation extends StatefulWidget {
  const ContentPagePresentation({
    super.key,
    required this.size,
    required this.baseUrl,
  });

  final Size size;
  final String baseUrl;

  @override
  State<ContentPagePresentation> createState() =>
      _ContentPagePresentationState();
}

class _ContentPagePresentationState extends State<ContentPagePresentation>
    with SingleTickerProviderStateMixin {
  late final AnimationController animationController;
  late final Animation<double> animationAlignment;
  bool isAnimating = false;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    );

    animationAlignment = Tween(begin: 1.0, end: -1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        AnimatedBuilder(
          animation: animationAlignment,
          builder: (context, child) => ClipRect(
            child: OverflowBox(
              alignment: Alignment(0, animationAlignment.value),
              maxHeight: MediaQuery.sizeOf(context).height * 1.5,
              child: Image.asset(
                '${widget.baseUrl}ArbolNavidad.webp',
                height: MediaQuery.sizeOf(context).height * 1.5,

                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          right: 0,
          child: Padding(
            padding: EdgeInsets.only(bottom: 20, left: 20, right: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                SizedBox(
                  width: widget.size.width * .9,
                  child: AnimatedOpacity(
                    opacity: isAnimating ? 0.0 : 1.0,
                    duration: Duration(milliseconds: 200),
                    child: Text(
                      "calendrier de l'Avent".toUpperCase(),
                      style: context.textTheme.displayLarge?.copyWith(
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                SizedBox(
                  width: widget.size.width * .8,

                  child: AnimatedOpacity(
                    opacity: isAnimating ? 0.0 : 1.0,
                    duration: Duration(milliseconds: 200),
                    child: Text(
                      "La navidad más linda porque te tengo a ti en mi vida.",
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                        color: Colors.white60,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),

                SizedBox(height: 10),

                InkWell(
                  onTap: () async {
                    setState(() {
                      isAnimating = true;
                    });

                    await animationController.forward();
                    if (!mounted) return;

                    setState(() {
                      isAnimating = false;
                    });
                    context.pushNamed(AdventCalendar.namePage);
                  },
                  child: AnimatedOpacity(
                    duration: Duration(milliseconds: 200),
                    opacity: isAnimating ? 0.0 : 1.0,
                    child: Container(
                      width: widget.size.width * .4,
                      decoration: BoxDecoration(
                        color: context.themeColor.onError,
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 15,
                      ),
                      child: Center(child: Text("continuar".toUpperCase())),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
