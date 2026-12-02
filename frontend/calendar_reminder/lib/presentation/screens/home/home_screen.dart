import 'dart:async';
import 'dart:math';
import 'package:calendar_reminder/presentation/provider/custom/pages/notifier_page_view.dart';
import 'package:calendar_reminder/presentation/shared/shared.dart';
import 'package:flutter/material.dart';
import 'package:calendar_reminder/presentation/provider/features/reminders/data/state/response/reminder_state.dart';

import 'package:calendar_reminder/core/theme/app_theme.dart';
import 'package:calendar_reminder/domain/entities/entities.dart';
import 'package:calendar_reminder/presentation/provider/features/reminders/data/notifier/response/reminder_notifier_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hugeicons/hugeicons.dart';

import 'package:calendar_reminder/core/extensions/extensions.dart';
import 'package:calendar_reminder/helpers/format/date/format_date.dart';
import 'package:calendar_reminder/presentation/widgets/widgets.dart';
import 'package:intl/intl.dart';

//TODO : ORGANIZAR IMPORTACIONES
class HomeScreen extends StatelessWidget {
  static const namePage = 'home-screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ContentPage());
  }
}

class ContentPage extends ConsumerStatefulWidget {
  const ContentPage({super.key});

  @override
  ConsumerState<ContentPage> createState() => _ContentPageState();
}

class _ContentPageState extends ConsumerState<ContentPage> {
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(reminderNotiferProvider.notifier).loadTodayReminders();
    });

    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final todaysReminders = ref.watch(reminderNotiferProvider);
    final int numPage = ref.watch(notifierPageView);

    ref.listen(notifierPageView, (previus, next) {
      if (previus != next) {
        pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 250),
          curve: Curves.ease,
        );
      }
    });

    return Stack(
      children: [
        Column(
          children: [
            SizedBox(height: 50),
            Shortcuts(
              onChangePage: (numPage) {
                ref.read(notifierPageView.notifier).updatePage(numPage);
              },
              numPage: numPage,
            ),

            Expanded(
              child: PageView(
                controller: pageController,
                scrollDirection: Axis.horizontal,
                children: <Widget>[
                  PrincipalPageReminder(todaysReminders: todaysReminders),

                  PageCalendar(),
                ],
              ),
            ),
          ],
        ),

        /* 
        Align(
          alignment: Alignment.center,
          child: CreateReminderForm(showForm: true),
        ), */
        CreateReminderPages(),
      ],
    );
  }
}

class PageCalendar extends StatefulWidget {
  const PageCalendar({super.key});

  @override
  State<PageCalendar> createState() => _PageCalendarState();
}

class _PageCalendarState extends State<PageCalendar> {
  int lengthDays = 7;

  late DateTime startDate;

  @override
  void initState() {
    startDate = DateUtils.dateOnly(DateTime.now());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: lengthDays,
      itemBuilder: (context, index) {
        final Color colorDay =
            context.listColors[Random().nextInt(context.listColors.length)];

        final date = startDate.add(Duration(days: index));

        return DayAgendaCard(
          date: DateUtils.dateOnly(date),
          colorDay: colorDay,
        );
      },
    );
  }
}

class DayAgendaCard extends StatelessWidget {
  final DateTime date;
  final Color colorDay;

  const DayAgendaCard({super.key, required this.date, required this.colorDay});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 10, left: 10, right: 10),
      decoration: BoxDecoration(
        color: Color.lerp(colorDay, Colors.white, .4),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('EEEE', 'es').format(date),
                  style: context.textTheme.bodyLarge?.copyWith(color: colorDay),
                ),
                Text(
                  DateFormat('dd').format(date),
                  style: context.textTheme.displayLarge?.copyWith(
                    color: colorDay,
                  ),
                ),
                Text(
                  DateFormat('MMM', 'es').format(date),
                  style: context.textTheme.displayLarge?.copyWith(
                    color: colorDay,
                    fontSize: 70,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 30),

          Expanded(
            child: HorizontalTimeline(date: date, colorDay: colorDay),
          ),
        ],
      ),
    );
  }
}

class HorizontalTimeline extends StatefulWidget {
  final DateTime date;
  final Color colorDay;

  const HorizontalTimeline({
    super.key,
    required this.date,
    required this.colorDay,
  });

  @override
  State<HorizontalTimeline> createState() => _HorizontalTimelineState();
}

class _HorizontalTimelineState extends State<HorizontalTimeline> {
  ScrollController scrollController = ScrollController();

  late List<int> hours;

  @override
  void initState() {
    super.initState();
    hours = List.generate(24, (index) => index);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final DateTime dateNow = DateTime.now();

      final int hourIndex = hours.indexWhere((hour) => hour == dateNow.hour);

      if (hourIndex != -1 && dateNow.day == widget.date.day) {
        final double offset = (hourIndex * 70).toDouble();
        scrollWidget(offset);
      }
    });
  }

  void scrollWidget(double offset) {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 100),
        curve: Curves.bounceIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,

      child: ListView.builder(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        itemCount: hours.length,
        itemBuilder: (context, index) {
          final hour = hours[index];

          return SizedBox(
            width: 70,
            //TODO : Hacer que sea mas grandesito o pequenio dependiendo si hay un recordatorio ahi.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  DateFormat('ha').format(
                    DateTime(
                      widget.date.year,
                      widget.date.month,
                      widget.date.day,
                      hour,
                    ),
                  ),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: widget.colorDay,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  height: 120,

                  decoration: BoxDecoration(
                    border: Border(left: BorderSide(color: widget.colorDay)),
                  ),

                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.all(8),
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: widget.colorDay,
                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Text("TE AMOOO"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class PrincipalPageReminder extends StatelessWidget {
  const PrincipalPageReminder({super.key, required this.todaysReminders});

  final ReminderState todaysReminders;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsGeometry.only(top: 0, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [SizedBox(height: 50), ContentDate()],
          ),
        ),

        SizedBox(height: 20),
        Align(
          alignment: AlignmentGeometry.bottomEnd,
          child: ContentTaskToday(
            isLoading: todaysReminders.isLoading,
            remindersToday: todaysReminders.todaysReminders,
          ),
        ),
      ],
    );
  }
}

class ContentTaskToday extends StatefulWidget {
  final bool? isLoading;
  final List<ReminderEntity>? remindersToday;

  const ContentTaskToday({
    super.key,
    required this.isLoading,
    required this.remindersToday,
  });

  @override
  State<ContentTaskToday> createState() => _ContentTaskTodayState();
}

class _ContentTaskTodayState extends State<ContentTaskToday> {
  double height = 550;
  double minHeight = 450;
  double maxHeight = 700;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: context.themeColor.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      padding: EdgeInsets.only(left: 10, right: 10, bottom: 15, top: 5),
      child: Column(
        children: [
          GestureDetector(
            onVerticalDragUpdate: (details) {
              setState(() {
                height = (height - details.delta.dy).clamp(
                  minHeight,
                  maxHeight,
                );
                if (height == maxHeight) {
                  (height + details.delta.dy).clamp(minHeight, maxHeight);

                  if (height == 450) {
                    return;
                  }
                }
              });
            },
            child: SizedBox(
              child: Align(
                alignment: Alignment.center,
                child: HugeIcon(icon: HugeIcons.strokeRoundedSolidLine01),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 10),
            child: Row(
              children: [
                Text(
                  "Tareas de hoy",
                  style: context.textTheme.titleLarge?.copyWith(
                    color: AppTheme.colorLigOnSurface,
                  ),
                ),
                Spacer(),
                /* CustomButton(
                  hint: "Recordatorios",
                  color: context.themeColor.tertiary,
                ), */
              ],
            ),
          ),

          widget.remindersToday!.isEmpty
              ? Expanded(child: EmptyData(hint: "No hay tareas por hoy."))
              : Expanded(
                  child: ListView.builder(
                    itemCount: widget.remindersToday?.length,
                    itemBuilder: (context, index) {
                      final ReminderEntity reminder =
                          widget.remindersToday![index];

                      final dateHourInit = TimeOfDay.fromDateTime(
                        reminder.dateInit,
                      ).format(context);

                      final dateHourEnd = TimeOfDay.fromDateTime(
                        reminder.dateEnd,
                      ).format(context);

                      final Duration leftTime = reminder.dateEnd.difference(
                        reminder.dateInit,
                      );

                      final Color colorContainer =
                          context.listColors[Random().nextInt(
                            context.listColors.length,
                          )];

                      return CardTask(
                        reminder: reminder,
                        dateHourInit: dateHourInit,
                        leftTime: leftTime,
                        dateHourEnd: dateHourEnd,
                        color: colorContainer,
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }
}

class CardTask extends StatelessWidget {
  const CardTask({
    super.key,
    required this.reminder,
    required this.dateHourInit,
    required this.leftTime,
    required this.dateHourEnd,
    required this.color,
  });

  final ReminderEntity reminder;
  final String dateHourInit;
  final Duration leftTime;
  final String dateHourEnd;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 225,
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 18),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 300,
            child: Text(
              reminder.reminder,
              style: context.textTheme.displaySmall?.copyWith(color: color),
              textAlign: TextAlign.start,
            ),
          ),
          Spacer(),
          ContentRangeHourTask(
            dateHourInit: dateHourInit,
            leftTime: leftTime,
            dateHourEnd: dateHourEnd,
            color: color,
          ),
        ],
      ),
    );
  }
}

class ContentRangeHourTask extends StatelessWidget {
  const ContentRangeHourTask({
    super.key,
    required this.dateHourInit,
    required this.leftTime,
    required this.dateHourEnd,
    required this.color,
  });

  final String dateHourInit;
  final Duration leftTime;
  final String dateHourEnd;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextHourTask(
          hour: dateHourInit.toString(),
          hint: "Inicio",
          foregoundHour: color,
        ),
        Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),

          decoration: BoxDecoration(
            color: color.withValues(alpha: .4),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(
            leftTime.toString().startsWith('0')
                ? "${leftTime.inMinutes} min."
                : "${leftTime.inHours} h ${leftTime.inMinutes} min.",
            style: context.textTheme.bodyLarge?.copyWith(color: color),
          ),
        ),
        TextHourTask(
          hour: dateHourEnd.toString(),
          hint: "Fin",
          foregoundHour: color,
        ),
      ],
    );
  }
}

class TextHourTask extends StatelessWidget {
  final String hour;
  final String hint;
  final Color foregoundHour;
  const TextHourTask({
    super.key,
    required this.hour,
    required this.hint,
    required this.foregoundHour,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: "$hour \n",
            style: context.textTheme.bodyLarge?.copyWith(
              color: foregoundHour,
              fontWeight: FontWeight.w800,
              fontSize: 22,
            ),
          ),
          TextSpan(
            text: hint,
            style: context.textTheme.bodyLarge?.copyWith(
              color: foregoundHour,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class Shortcuts extends StatefulWidget {
  final Function(int numPage) onChangePage;
  final int numPage;

  const Shortcuts({
    super.key,
    required this.onChangePage,
    required this.numPage,
  });

  @override
  State<Shortcuts> createState() => _ShortcutsState();
}

class _ShortcutsState extends State<Shortcuts> {
  final List<String> pagesShorcuts = ["Hoy", "Calendario"];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
      child: Row(
        children: [
          ...List.generate(pagesShorcuts.length, (index) {
            final String page = pagesShorcuts[index];

            return Container(
              margin: EdgeInsets.only(right: 10),
              child: CustomButton(
                hint: page,
                color: context.themeColor.primary,
                isFilled: (index == widget.numPage),
                onTap: () => widget.onChangePage(index),
              ),
            );
          }),
          Spacer(),
          CustomIconButton(icon: HugeIcons.strokeRoundedAdd01, onAction: () {}),
        ],
      ),
    );
  }
}

class ContentDate extends StatefulWidget {
  const ContentDate({super.key});

  @override
  State<ContentDate> createState() => _ContentDateState();
}

class _ContentDateState extends State<ContentDate> {
  late Timer _timer;
  String timeFormat = FormatDate.formatHour();

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic((const Duration(seconds: 30)), (timer) {
      updateFormat();
    });
  }

  void updateFormat() {
    String formatHour = FormatDate.formatHour();

    setState(() {
      timeFormat = formatHour;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          FormatDate.formatDay(),
          style: context.textTheme.titleLarge?.copyWith(
            color: context.themeColor.onSurface,
          ),
        ),
        SizedBox(height: 2),
        Text(
          timeFormat,
          style: context.textTheme.displayLarge?.copyWith(
            fontSize: 80,
            color: context.themeColor.onSurface,
          ),
        ),

        Text(
          FormatDate.formatMonth().toUpperCase(),
          style: context.textTheme.displayLarge?.copyWith(
            fontSize: 80,
            letterSpacing: 5,
            color: context.themeColor.onSurface,
          ),
        ),
      ],
    );
  }
}
