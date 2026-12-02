import 'package:flutter_riverpod/legacy.dart';

final notifierPageView = StateNotifierProvider<NotifierPage, int>(
  (ref) => NotifierPage(),
);

class NotifierPage extends StateNotifier<int> {
  NotifierPage() : super(0);

  void updatePage(int numPage) {
    state = numPage;
  }
}
