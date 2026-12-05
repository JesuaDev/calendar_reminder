import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/presentation/provider/custom/pages/state/surprise_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final showSurpriseProvider =
    NotifierProvider<ShowSurpriseNotifier, SurpriseState>(
      ShowSurpriseNotifier.new,
    );

class ShowSurpriseNotifier extends Notifier<SurpriseState> {
  @override
  SurpriseState build() => SurpriseState();

  void showSurprise(AdventEntity? advent, bool isShow) {
    state = state.copyWith(advent, isShow);
  }
}
