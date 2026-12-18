import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/infraestructure/dtos/dtos.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/tree_decoration_model_response.dart';

abstract class TreeDecorationDatasource {
  Future<ResponseApi<List<TreeDecorationModelResponse>>> getDecorationTree();

  Future<ResponseApi<TreeDecorationModelResponse>> updateOrAddDecoration(
    TreeDecorationDtos dtos,
  );
}
