import 'dart:ui';

import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/presentation/widgets/buttons/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CreateReminderPages extends StatelessWidget {
  const CreateReminderPages({super.key});

  @override
  Widget build(BuildContext context) {
    final baseAssetUrl = 'assets/images/figures/';

    return ContentPageView(baseAssetUrl: baseAssetUrl);
  }
}

class ContentPageView extends StatelessWidget {
  const ContentPageView({super.key, required this.baseAssetUrl});

  final String baseAssetUrl;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(
          decoration: BoxDecoration(
            color: context.themeColor.surface.withValues(alpha: .6),
          ),
          child: PageView(
            physics: NeverScrollableScrollPhysics(),
            children: [ContentPageNameReminder(baseAssetUrl: baseAssetUrl)],
          ),
        ),
      ),
    );
  }
}

class ContentPageNameReminder extends StatelessWidget {
  const ContentPageNameReminder({super.key, required this.baseAssetUrl});

  final String baseAssetUrl;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Positioned(
          top: 150,
          right: 0,
          child: ContainerCharacter(
            size: size,
            message: "¿Qué recordatorio crearemos hoy?",
            image: "${baseAssetUrl}ballenin.png",
          ),
        ),

        Align(
          alignment: Alignment.center,
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    fillColor: context.themeColor.onSecondary,
                    hint: Text(
                      "Recordatorio",
                      style: context.textTheme.bodyLarge?.copyWith(
                        color: Colors.white30,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 25),

                SizedBox(
                  width: size.width * .8,
                  child: Text(
                    "Mi amor porfavor escriba el nombre del recordatorio que sea algo descriptivo. Te amo",
                    style: context.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),

        Align(
          alignment: AlignmentGeometry.bottomCenter,
          child: Container(
            width: size.width,
            height: 60,
            margin: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: CustomButton(
              hint: "Continuar",
              color: context.themeColor.secondary,
              icon: HugeIcons.strokeRoundedArrowRight01,
              isFilled: true,
            ),
          ),
        ),
      ],
    );
  }
}

class ContainerCharacter extends StatelessWidget {
  final String message;
  final String image;
  const ContainerCharacter({
    super.key,
    required this.size,
    required this.message,
    required this.image,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 12),
          decoration: BoxDecoration(
            color: context.themeColor.secondary,
            borderRadius: BorderRadius.circular(25),
          ),
          width: size.width * .5,
          child: Text(message, style: context.textTheme.bodyLarge),
        ),
        SizedBox(height: 200, child: Image.asset(image)),
      ],
    );
  }
}
