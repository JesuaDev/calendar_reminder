import 'package:calendar_reminder/core/api/response/error_response.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';

class AdventState {
  final bool? isLoading;
  final int? statusCode;
  final String? message;
  final ErrorEntity? error;
  final List<AdventEntity>? itemsAdventCalendar;

  AdventState({
    this.isLoading = false,
    this.statusCode,
    this.message = '',
    this.error,
    this.itemsAdventCalendar = const [],
  });

  AdventState copyWith({
    bool? isLoading = false,
    int? statusCode,
    String? message,
    ErrorEntity? error,
    List<AdventEntity>? itemsAdventCalendar,
  }) => AdventState(
    isLoading: isLoading ?? this.isLoading,
    statusCode: statusCode ?? this.statusCode,
    message: message ?? this.message,
    error: error ?? this.error,
    itemsAdventCalendar: itemsAdventCalendar ?? this.itemsAdventCalendar,
  );
}
