import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';

class SurpriseState {
  final AdventEntity? advent;
  final bool? isShow;

  SurpriseState({this.advent, this.isShow = false});

  SurpriseState copyWith(AdventEntity? advent, bool? isShow) => SurpriseState(
    advent: advent ?? this.advent,
    isShow: isShow ?? this.isShow,
  );
}
