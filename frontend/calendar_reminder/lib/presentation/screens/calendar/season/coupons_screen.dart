import 'package:calendar_reminder/core/extensions/theme/color_scheme_extension.dart';
import 'package:calendar_reminder/core/extensions/theme/font_scheme_extension.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/gift_advent_entity.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/notifier/response/advent/advent_notifier_provider.dart';
import 'package:calendar_reminder/presentation/shared/enums/cupon_style_enum.dart';
import 'package:calendar_reminder/presentation/shared/navigation/custom_navigation_bar.dart';
import 'package:calendar_reminder/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CouponsScreen extends StatelessWidget {
  static const String namePage = 'coupons';

  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: BodyCoupons());
  }
}

class BodyCoupons extends ConsumerStatefulWidget {
  const BodyCoupons({super.key});

  @override
  ConsumerState<BodyCoupons> createState() => _BodyCouponsState();
}

class _BodyCouponsState extends ConsumerState<BodyCoupons> {
  @override
  Widget build(BuildContext context) {
    final advent = ref.watch(adventNotifierProvider);

    final List<AdventEntity>? adventsFilter = advent.itemsAdventCalendar
        ?.where((item) => item.gift != null && item.gift!.typeGift == "cupon")
        .toList();

    final Size size = MediaQuery.of(context).size;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                SizedBox(
                  width: size.width * .8,
                  child: Text(
                    "Sorpresas desbloqueadas".toUpperCase(),
                    style: context.textTheme.displayMedium?.copyWith(
                      color: context.themeColor.onError,
                      fontSize: 30,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 40),
                adventsFilter!.isNotEmpty
                    ? Expanded(
                        child: ListView.builder(
                          itemCount: adventsFilter.length,
                          itemBuilder: (context, index) {
                            final gift = adventsFilter[index].gift;

                            return CouponCard(
                              style: CouponStyle.green,
                              title: gift!.title,
                              description: gift.message!,
                            );
                          },
                        ),
                      )
                    : Align(
                        alignment: AlignmentGeometry.center,
                        child: EmptyData(hint: "No hay cupones aun"),
                      ),
              ],
            ),

            CustomNavigationBar(),
          ],
        ),
      ),
    );
  }
}
