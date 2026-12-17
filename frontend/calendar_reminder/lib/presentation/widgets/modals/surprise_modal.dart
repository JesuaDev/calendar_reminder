import 'package:animate_do/animate_do.dart';
import 'package:calendar_reminder/core/extensions/theme/color_scheme_extension.dart';
import 'package:calendar_reminder/core/extensions/theme/font_scheme_extension.dart';
import 'package:calendar_reminder/core/theme/images_loading.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/presentation/provider/custom/pages/state/surprise_state.dart';
import 'package:calendar_reminder/presentation/shared/shared.dart';

import 'package:calendar_reminder/presentation/widgets/feedback/empty_data.dart';
import 'package:flutter/material.dart';

class SurpriseModal extends StatelessWidget {
  const SurpriseModal({
    super.key,
    required this.size,
    required this.baseUrl,
    required this.showSurprise,
    required this.onCancelShow,
  });

  final Size size;
  final String baseUrl;
  final SurpriseState showSurprise;
  final Function(AdventEntity? advent, bool show) onCancelShow;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          width: size.width,
          height: size.height,
          color: Colors.black38,
        ),

        Align(
          alignment: AlignmentGeometry.center,
          child: ZoomIn(
            duration: const Duration(milliseconds: 350),
            child: AnimatedContainer(
              width: size.width,
              height: size.height * .6,
              margin: EdgeInsets.symmetric(horizontal: 20),
              duration: const Duration(milliseconds: 500),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: BodySurprise(
                baseUrl: baseUrl,
                showSurprise: showSurprise,
                size: size,
                onCancelShow: onCancelShow,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class BodySurprise extends StatelessWidget {
  const BodySurprise({
    super.key,
    required this.baseUrl,
    required this.showSurprise,
    required this.size,
    required this.onCancelShow,
  });

  final String baseUrl;
  final SurpriseState showSurprise;
  final Size size;
  final Function(AdventEntity? advent, bool show) onCancelShow;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
            child: OverflowBox(
              alignment: Alignment.topCenter,
              maxHeight: double.infinity,
              child: Image.asset(
                "${baseUrl}background12.jpeg",
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
        ),
        showSurprise.advent != null
            ? MessageSurprise(
                size: size,
                showSurprise: showSurprise,
                onCancelShow: onCancelShow,
              )
            : EmptyData(hint: "No hay una sorpresa aun para este dia."),
      ],
    );
  }
}

class MessageSurprise extends StatelessWidget {
  const MessageSurprise({
    super.key,
    required this.size,
    required this.showSurprise,
    required this.onCancelShow,
  });

  final Size size;
  final SurpriseState showSurprise;
  final Function(AdventEntity? advent, bool show) onCancelShow;

  @override
  Widget build(BuildContext context) {
    final bool giftNotNull = showSurprise.advent!.gift != null;

    return Positioned(
      left: 0,
      top: 0,
      right: 0,
      child: Padding(
        padding: EdgeInsetsGeometry.only(
          top: 160,
          bottom: 10,
          right: 10,
          left: 10,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                SizedBox(
                  height: size.height * .32,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: constraints.maxWidth * .90,
                          child: Text(
                            showSurprise.advent!.title,
                            style: context.textTheme.titleLarge?.copyWith(
                              color: context.themeColor.onError,
                              fontSize: 40,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        SizedBox(height: 20),

                        if (giftNotNull &&
                            showSurprise.advent!.gift!.typeGift == "musica")
                          MusicPlayer(
                            url: showSurprise.advent!.gift!.imageGift!,
                            constraint: constraints.maxWidth,
                            baseUrlImage: baseUrl,
                          ),

                        SizedBox(
                          width: constraints.maxWidth * .90,
                          child: Text(
                            showSurprise.advent!.message!,
                            style: !giftNotNull
                                ? context.textTheme.titleLarge?.copyWith(
                              color: context.themeColor.surface,
                                  )
                                : context.textTheme.bodyLarge?.copyWith(
                                    color: context.themeColor.surface,
                                  ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),

                InkWell(
                  onTap: () => onCancelShow(null, false),
                  child: Container(
                    width: constraints.maxWidth * .4,
                    decoration: BoxDecoration(
                      color: context.themeColor.onError,
                    ),
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    child: Center(child: Text("Cerrar".toUpperCase())),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
