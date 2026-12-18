import 'package:calendar_reminder/core/api/response/error_response.dart';
import 'package:calendar_reminder/infraestructure/dtos/dtos.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/data/state/response/advent/tree_decoration_state.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/infraestructure/repository/tree_decoration_repository_impl_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final treeDecorationProvider =
    NotifierProvider<TreeDecorationNotifier, TreeDecorationState>(
      TreeDecorationNotifier.new,
    );

class TreeDecorationNotifier extends Notifier<TreeDecorationState> {
  @override
  TreeDecorationState build() => TreeDecorationState();

  Future<void> getDecorations() async {
    try {
      final minLoadingTime = const Duration(milliseconds: 800);

      state = state.copyWith(isLoading: true, error: null);
      final DateTime start = DateTime.now();

      final repository = ref.read(treeDecorationRepositoryImplProvider);
      final response = await repository.getDecorationTree();

      final elapsed = DateTime.now().difference(start);

      if (elapsed < minLoadingTime) {
        await Future.delayed(minLoadingTime - elapsed);
      }

      state = state.copyWith(
        isLoading: false,
        statusCode: response.statusCode,
        message: response.message,
        decorations: response.data,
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

  Future<void> updateOrAddDecoration(TreeDecorationDtos dtos) async {
    try {
      final minLoadingTime = const Duration(milliseconds: 800);

      state = state.copyWith(isLoading: true, error: null);
      final DateTime start = DateTime.now();

      final repository = ref.read(treeDecorationRepositoryImplProvider);
      final response = await repository.updateOrAddDecoration(dtos);

      final elapsed = DateTime.now().difference(start);

      if (elapsed < minLoadingTime) {
        await Future.delayed(minLoadingTime - elapsed);
      }

      final decoration = response.data;

      final decorations = [...?state.decorations];

      final index = decorations.indexWhere(
        (item) => item.gift.idGift == decoration.gift.idGift,
      );

      if (index == -1) {
        decorations.add(decoration);
      } else {
        decorations[index] = decoration;
      }

      state = state.copyWith(
        isLoading: false,
        statusCode: response.statusCode,
        message: response.message,
        decoration: decoration,
        decorations: decorations,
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
