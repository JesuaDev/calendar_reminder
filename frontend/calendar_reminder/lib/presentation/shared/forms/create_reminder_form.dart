import 'dart:ui';

import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/presentation/screens/auth/login_screen.dart';
import 'package:calendar_reminder/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';

class CreateReminderForm extends StatelessWidget {
  final bool showForm;
  const CreateReminderForm({super.key, required this.showForm});

  @override
  Widget build(BuildContext context) {
    return showForm ? BodyCreateReminder() : SizedBox.shrink();
  }
}

class BodyCreateReminder extends StatelessWidget {
  const BodyCreateReminder({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),

        child: Container(
          width: size.width * .9,
          height: size.height * .7,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: context.themeColor.surface.withValues(alpha: .7),
          ),

          child: ContentForm(),
        ),
      ),
    );
  }
}

class ContentForm extends StatefulWidget {
  const ContentForm({super.key});

  @override
  State<ContentForm> createState() => _ContentFormState();
}

class _ContentFormState extends State<ContentForm> {
  bool isDescription = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Nuevo Recordatorio", style: context.textTheme.titleLarge),
        SizedBox(height: 25),

        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            LabelAndInput(label: "Recordatorio"),
            SizedBox(width: 8),
            CustomIconButton(
              borderRadius: 20,
              icon: HugeIcons.strokeRoundedTaskAdd01,
              onAction: () {
                setState(() {
                  isDescription = !isDescription;
                  debugPrint("Este es el resultado $isDescription");
                });
              },
              heightButton: 60,
            ),
          ],
        ),
        SizedBox(height: 25),
        isDescription
            ? AnimatedOpacity(
                opacity: 1,
                duration: const Duration(milliseconds: 500),
                child: LabelAndInput(label: "Descripcion (Opcional)", lines: 2),
              )
            : SizedBox.shrink(),
      ],
    );
  }
}

class LabelAndInput extends StatelessWidget {
  final String label;
  final int lines;

  const LabelAndInput({super.key, required this.label, this.lines = 1});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: context.textTheme.bodyLarge),
          SizedBox(height: 8),
          TextFormField(
            decoration: InputDecoration(
              fillColor: context.themeColor.onSecondary,
            ),
            maxLines: lines,
          ),
        ],
      ),
    );
  }
}
