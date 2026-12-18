import 'package:calendar_reminder/domain/entities/calendar/advent/tree_decoration_entity.dart';
import 'package:calendar_reminder/infraestructure/mappers/calendar/advent/gift_mapper.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/tree_decoration_model_response.dart';

class TreeDecorationMapper {
  static TreeDecorationEntity treeDecorationToEntity(
    TreeDecorationModelResponse treeModelResponse,
  ) => TreeDecorationEntity(
    gift: GiftMapper.gitftAdventToEntity(treeModelResponse.gift),
    x: treeModelResponse.x,
    y: treeModelResponse.y,
    scale: treeModelResponse.scale,
    rotate: treeModelResponse.rotate,
    isPlaced: treeModelResponse.isPlaced,
  );
}
