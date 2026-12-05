import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CustomButton extends StatelessWidget {
  final bool isFilled;
  final Color color;
  final String hint;
  final VoidCallback? onTap;
  final dynamic icon;
  final double radius; 

  const CustomButton({
    super.key,
    this.isFilled = false,
    required this.hint,
    required this.color,
    this.onTap,
    this.icon,
    this.radius = 25,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),

        decoration: BoxDecoration(
          color: isFilled ? color : Colors.transparent,
          border: Border.all(
            width: 1,
            color: isFilled ? Colors.transparent : color,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              hint,
              style: context.textTheme.bodyLarge?.copyWith(
                color: isFilled ? Colors.white : color,
                fontWeight: FontWeight.bold,
              ),
            ),

            icon != null
                ? HugeIcon(icon: icon, color: Colors.white)
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
