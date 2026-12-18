import 'package:flutter_riverpod/legacy.dart';

final notifierNavigation = StateNotifierProvider<NotifierNavigation, int>((
  ref,
) {
  return NotifierNavigation();
});

class NotifierNavigation extends StateNotifier<int> {
  NotifierNavigation() : super(0);

  void currentNavigation(int current) {
    state = current;
  }
}
