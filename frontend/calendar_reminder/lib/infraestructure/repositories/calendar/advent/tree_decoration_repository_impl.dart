import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/calendar/advent/tree_decoration_datasource.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/tree_decoration_entity.dart';
import 'package:calendar_reminder/domain/repositories/calendar/advent/tree_decoration_repository.dart';
import 'package:calendar_reminder/infraestructure/dtos/advent/tree_decoration_dtos.dart';
import 'package:calendar_reminder/infraestructure/mappers/calendar/advent/tree_decoration_mapper.dart';

class TreeDecorationRepositoryImpl implements TreeDecorationRepository {
  final TreeDecorationDatasource datasource;

  TreeDecorationRepositoryImpl({required this.datasource});

  @override
  Future<ResponseApi<List<TreeDecorationEntity>>> getDecorationTree() async {
    final response = await datasource.getDecorationTree();

    return response.mapList(
      (decoration) => decoration
          .map((item) => TreeDecorationMapper.treeDecorationToEntity(item))
          .toList(),
    );
  }

  @override
  Future<ResponseApi<TreeDecorationEntity>> updateOrAddDecoration(
    TreeDecorationDtos dtos,
  ) async {
    final response = await datasource.updateOrAddDecoration(dtos);

    return response.map(
      (decoration) => TreeDecorationMapper.treeDecorationToEntity(decoration),
    );
  }
}
