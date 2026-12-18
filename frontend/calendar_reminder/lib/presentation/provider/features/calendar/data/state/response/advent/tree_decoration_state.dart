import 'package:calendar_reminder/core/api/response/error_response.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/tree_decoration_entity.dart';

class TreeDecorationState {
  final bool? isLoading;
  final int? statusCode;
  final String? message;
  final ErrorEntity? error;
  final List<TreeDecorationEntity>? decorations;
  final TreeDecorationEntity? decoration;

  TreeDecorationState({
    this.isLoading = false,
    this.statusCode,
    this.message = " ",
    this.error,
    this.decorations = const [],
    this.decoration,
  });

  TreeDecorationState copyWith({
    bool? isLoading = false,
    String? message,
    int? statusCode,
    ErrorEntity? error,
    List<TreeDecorationEntity>? decorations,
    TreeDecorationEntity? decoration,
  }) => TreeDecorationState(
    isLoading: isLoading ?? this.isLoading,
    message: message ?? this.message,
    statusCode: statusCode ?? this.statusCode,
    error: error ?? this.error,
    decorations: decorations ?? decorations,
    decoration: decoration ?? this.decoration,
  );
}
