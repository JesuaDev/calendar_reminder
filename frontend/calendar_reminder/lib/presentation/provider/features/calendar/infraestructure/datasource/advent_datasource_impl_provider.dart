import 'package:calendar_reminder/infraestructure/datasources/calendar/advent/advent_surprise_datasource_impl.dart';
import 'package:calendar_reminder/presentation/provider/config/network/dio/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final adventDatasourceImplProvider = Provider<AdventSurpriseDatasourceImpl>((
  ref,
) {
  final Dio dio = ref.watch(dioProvider);
  return AdventSurpriseDatasourceImpl(dio: dio);
});
