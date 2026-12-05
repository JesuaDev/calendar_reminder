import 'package:calendar_reminder/infraestructure/repositories/calendar/advent/advent_surprise_repository_impl.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/infraestructure/datasource/advent_datasource_impl_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final adventRepositoryImplProvider = Provider<AdventSurpriseRepositoryImpl>((
  ref,
) {
  final datasource = ref.watch(adventDatasourceImplProvider);
  return AdventSurpriseRepositoryImpl(datasource: datasource);
});
