import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/core/navigation/navigate_items.dart';
import 'package:calendar_reminder/presentation/provider/custom/navigation/notifier_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

class CustomNavigationBar extends ConsumerStatefulWidget {
  const CustomNavigationBar({super.key});

  @override
  ConsumerState<CustomNavigationBar> createState() =>
      _CustomNavigationBarState();
}

class _CustomNavigationBarState extends ConsumerState<CustomNavigationBar> {
  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    final currentIndex = ref.watch(notifierNavigation);

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        height: 70,
        width: size.width * .5,
        margin: EdgeInsets.only(bottom: 20),
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
        decoration: BoxDecoration(
          color: context.themeColor.error,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(NavigateItems.listNavigations.length, (
            index,
          ) {
            final item = NavigateItems.listNavigations[index];
            isActive = currentIndex == index;

            return InkWell(
              onTap: () {
                ref.read(notifierNavigation.notifier).currentNavigation(index);

                context.pushNamed(item.namePage);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                height: 55,
                width: 55,
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isActive
                      ? context.themeColor.onSurface
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: HugeIcon(
                  icon: item.icon,
                  color: isActive
                      ? context.themeColor.error
                      : context.themeColor.onSurface,
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
