import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:calendar_reminder/core/extensions/theme/color_scheme_extension.dart';
import 'package:calendar_reminder/core/extensions/theme/font_scheme_extension.dart';
import 'package:calendar_reminder/core/theme/images_loading.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/gift_advent_entity.dart';
import 'package:calendar_reminder/presentation/provider/custom/pages/state/surprise_state.dart';
import 'package:calendar_reminder/presentation/shared/shared.dart';

import 'package:calendar_reminder/presentation/widgets/feedback/empty_data.dart';
import 'package:calendar_reminder/presentation/widgets/feedback/loading_page.dart';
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
    final GiftAdventEntity? gift = showSurprise.advent?.gift;
    //?Validations
    final bool giftNotNull = showSurprise.advent!.gift != null;
    final bool isPhotograph = gift!.typeGift == "fotografia";
    final bool isVideo = gift.typeGift == "video";
    final bool isMusic = gift.typeGift == "musica";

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
                        if (!(giftNotNull && (isPhotograph || isVideo)))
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

                        if (giftNotNull && isMusic)
                          MusicPlayer(
                            url: showSurprise.advent!.gift!.multimedia!,
                            constraint: constraints.maxWidth,
                            baseUrlImage: baseUrl,
                          ),

                        if (giftNotNull && (isPhotograph || isVideo))
                          MultimediaFrame(
                            gift: gift,
                            showSurprise: showSurprise,
                            constraint: constraints.maxWidth * .8,
                          ),

                        SizedBox(
                          width: constraints.maxWidth * .90,
                          child: Text(
                            showSurprise.advent!.message!,
                            style: !giftNotNull
                                ? context.textTheme.titleLarge?.copyWith(
                                    color: context.themeColor.surface,
                                  )
                                : context.textTheme.bodyMedium?.copyWith(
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

class MultimediaFrame extends StatelessWidget {
  const MultimediaFrame({
    super.key,
    required this.gift,
    required this.showSurprise,
    required this.constraint,
  });

  final GiftAdventEntity? gift;
  final SurpriseState showSurprise;
  final double constraint;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white),
      margin: EdgeInsets.only(bottom: 30),
      padding: EdgeInsets.only(top: 8, left: 8, right: 8, bottom: 15),
      child: Column(
        children: [
          gift!.typeGift == "fotografia"
              ? CachedNetworkImage(
                  imageUrl: gift!.multimedia!,
                  placeholder: (context, url) {
                    return LoadingPage();
                  },
                )
              : SizedBox(
                  width: constraint,
                  height: 300,
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: CustomVideoPlayer(url: gift!.multimedia!),
                  ),
                ),
          SizedBox(height: 20),
          Text(
            showSurprise.advent!.title,
            style: context.textTheme.titleLarge?.copyWith(
              color: context.themeColor.surface,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
