import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/presentation/screens/calendar/season/advent_calendar.dart';
import 'package:calendar_reminder/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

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
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 10),
      child: PageView(
        children: [ContentPagePresentation(size: size, baseUrl: baseUrl)],
      ),
    );
  }
}

class ContentPagePresentation extends StatelessWidget {
  const ContentPagePresentation({
    super.key,
    required this.size,
    required this.baseUrl,
  });

  final Size size;
  final String baseUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: size.height * .8,
                child: Image.asset(
                  "${baseUrl}Arbol_navidad.png",
                  fit: BoxFit.contain,
                  alignment: Alignment.bottomCenter,
                ),
              ),
              SizedBox(
                width: size.width * .8,
                child: Text(
                  "calendrier de l'Avent".toUpperCase(),
                  style: context.textTheme.displayLarge?.copyWith(
                    color: context.themeColor.onError,
                  ),
                ),
              ),
              SizedBox(height: 10),

              SizedBox(
                width: size.width * .8,
                height: 110,
                child: SingleChildScrollView(
                  child: Text(
                    "En esta navidad quiero ser muy feliz a tu lado, asi como lo e sido estos dos meses, son dos meses tan maravillosos, increibles, y que los mantengo tanto en mi corazon, eres la persona que me hace feliz, muy feliz, eres la persona que me llena de tanto amor, gracias. Te amo, y espero te guste este pequeño regalo",
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontSize: 16,
                      color: context.themeColor.onSurface.withValues(alpha: .6),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              SizedBox(height: 50),
        
              SizedBox(
                width: size.width * .8,
                child: CustomButton(
                  hint: "Continuar",
                  icon: HugeIcons.strokeRoundedArrowRight01,
                  isFilled: true,
                  color: context.themeColor.onError,
                  onTap: () => context.pushNamed(AdventCalendar.namePage),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
