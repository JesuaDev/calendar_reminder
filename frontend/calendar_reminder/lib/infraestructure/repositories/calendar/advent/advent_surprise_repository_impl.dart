import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/calendar/advent/advent_surprise_datasource.dart';
import 'package:calendar_reminder/domain/entities/calendar/advent/advent_entity.dart';
import 'package:calendar_reminder/domain/repositories/calendar/advent/advent_surprice_repository.dart';
import 'package:calendar_reminder/infraestructure/mappers/calendar/advent/advent_mapper.dart';

class AdventSurpriseRepositoryImpl implements AdventSurpriceRepository {
  final AdventSurpriseDatasource datasource;

  AdventSurpriseRepositoryImpl({required this.datasource});
  @override
  Future<ResponseApi<List<AdventEntity>>> unlockDaySurprise() async {
    final response = await datasource.unlockDaySurprise();

    return response.mapList(
      (advent) => advent
          .map((item) => AdventMapper.adventCalendarToEntity(item))
          .toList(),
    );
  }
}
