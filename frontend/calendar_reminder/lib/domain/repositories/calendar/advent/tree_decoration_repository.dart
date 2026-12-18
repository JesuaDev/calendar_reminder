import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/tree_decoration_entity.dart';
import 'package:calendar_reminder/infraestructure/dtos/dtos.dart';

abstract class TreeDecorationRepository {
  Future<ResponseApi<List<TreeDecorationEntity>>> getDecorationTree();

  Future<ResponseApi<TreeDecorationEntity>> updateOrAddDecoration(
    TreeDecorationDtos dtos,
  );
}
