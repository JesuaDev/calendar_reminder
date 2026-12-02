import 'package:flutter/material.dart';
import 'package:calendar_reminder/core/extensions/theme/font_scheme_extension.dart';
import 'package:calendar_reminder/core/theme/app_theme.dart';

class EmptyData extends StatelessWidget {
  final String hint;

  const EmptyData({super.key, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 80,
          child: Image.asset(
            "assets/images/figures/tortuga.png",
            color: AppTheme.colorLigOnSurface,
          ),
        ),
        SizedBox(height: 10),
        Text(
          hint,
          style: context.textTheme.bodyLarge?.copyWith(
            color: AppTheme.colorLigOnSurface,
          ),
        ),
      ],
    );
  }
}
