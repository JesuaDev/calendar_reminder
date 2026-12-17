import 'package:calendar_reminder/core/api/response/error_response.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/state/response/advent/advent_state.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/infraestructure/repository/advent_repository_impl_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final adventNotifierProvider = NotifierProvider<AdventNotifier, AdventState>(
  AdventNotifier.new,
);

class AdventNotifier extends Notifier<AdventState> {
  @override
  AdventState build() => AdventState();

  Future<void> getUnlockItemAdven() async {
    try {
      final minLoadingTime = const Duration(milliseconds: 800);

      state = state.copyWith(isLoading: true, error: null);
      final DateTime start = DateTime.now();

      final repository = ref.read(adventRepositoryImplProvider);
      final response = await repository.unlockDaySurprise();

      final elapsed = DateTime.now().difference(start);

      if (elapsed < minLoadingTime) {
        await Future.delayed(minLoadingTime - elapsed);
      }

    
      state = state.copyWith(
        isLoading: false,
        statusCode: response.statusCode,
        message: response.message,
        itemsAdventCalendar: response.data,
      );
    } on ErrorEntity catch (e) {
   
      state = state.copyWith(
        error: ErrorEntity(
          statusCode: e.statusCode,
          message: e.message,
          details: e.details,
        ),
      );
    }
  }
}
