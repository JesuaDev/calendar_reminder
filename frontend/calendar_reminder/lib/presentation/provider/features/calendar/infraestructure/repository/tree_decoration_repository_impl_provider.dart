import 'package:calendar_reminder/domain/repositories/calendar/advent/tree_decoration_repository.dart';
import 'package:calendar_reminder/infraestructure/repositories/calendar/advent/tree_decoration_repository_impl.dart';
import 'package:calendar_reminder/presentation/provider/features/calendar/infraestructure/datasource/tree_decoration_datasource_impl_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final treeDecorationRepositoryImplProvider = Provider<TreeDecorationRepository>(
  (ref) {
    final datasource = ref.watch(treeDecorationDatasourceImplProvider);

    return TreeDecorationRepositoryImpl(datasource: datasource);
  },
);
