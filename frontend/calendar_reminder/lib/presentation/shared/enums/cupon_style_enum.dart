import 'package:flutter/material.dart';

enum CouponStyle {
  red(
    image: 'assets/images/figures/red.png',
    textColor: Color(0xFFFFF3D6),
    secondaryColor: Color(0xFFFFD9C5),
  ),
  green(
    image: 'assets/images/figures/green.png',
    textColor: Color(0xFF103F2C),
    secondaryColor: Color(0xFF174D35),
  ),
  cream(
    image: 'assets/images/figures/cream.png',
    textColor: Color(0xFFA51D29),
    secondaryColor: Color(0xFF654B3B),
  );

  final String image;
  final Color textColor;
  final Color secondaryColor;

  const CouponStyle({
    required this.image,
    required this.textColor,
    required this.secondaryColor,
  });
}
