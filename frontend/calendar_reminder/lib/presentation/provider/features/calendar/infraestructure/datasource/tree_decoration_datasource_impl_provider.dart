import 'package:calendar_reminder/domain/datasources/calendar/advent/tree_decoration_datasource.dart';
import 'package:calendar_reminder/infraestructure/datasources/calendar/advent/tree_decoration_datasource_impl.dart';
import 'package:calendar_reminder/presentation/provider/config/network/dio/dio_provider.dart';
import 'package:dio/dio.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final treeDecorationDatasourceImplProvider = Provider<TreeDecorationDatasource>(
  (ref) {
    final Dio dio = ref.watch(dioProvider);

    return TreeDecorationDatasourceImpl(dio: dio); 
  },
);
