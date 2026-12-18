import 'package:calendar_reminder/presentation/shared/enums/cupon_style_enum.dart';
import 'package:flutter/material.dart';

class CouponCard extends StatelessWidget {
  final CouponStyle style;
  final String title;
  final String description;

  const CouponCard({
    super.key,
    required this.style,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.3,
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(style.image),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: style.textColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: style.secondaryColor, fontSize: 14),
                  ),
                ],
              ),
            ),
            const Expanded(flex: 1, child: SizedBox()),
          ],
        ),
      ),
    );
  }
}
