import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/calendar/advent/tree_decoration_datasource.dart';
import 'package:calendar_reminder/helpers/handling/error_handling.dart';
import 'package:calendar_reminder/infraestructure/dtos/advent/tree_decoration_dtos.dart';
import 'package:calendar_reminder/infraestructure/models/calendar/advent/tree_decoration_model_response.dart';
import 'package:dio/dio.dart';

class TreeDecorationDatasourceImpl implements TreeDecorationDatasource {
  final Dio dio;

  TreeDecorationDatasourceImpl({required this.dio});

  @override
  Future<ResponseApi<List<TreeDecorationModelResponse>>>
  getDecorationTree() async {
    try {
      final response = await dio.get("/calendar/tree");

      final dynamic body = response.data;
      final List<dynamic> dataTreeDecoration = body["data"];

      final int? statusCode = response.statusCode;
      final String? message = body["message"];

      final List<TreeDecorationModelResponse> decorationsTree =
          dataTreeDecoration
              .map((item) => TreeDecorationModelResponse.fromJson(item))
              .toList();

      return ResponseApi(
        statusCode: statusCode,
        message: message,
        data: decorationsTree,
      );
    } on DioException catch (e) {
      throw ErrorHandling.mapDioException(e);
    } on TypeError catch (_) {
      throw ErrorHandling.typeError();
    } on FormatException catch (e) {
      throw ErrorHandling.typeError(details: e.message);
    }
  }

  @override
  Future<ResponseApi<TreeDecorationModelResponse>> updateOrAddDecoration(
    TreeDecorationDtos dtos,
  ) async {
    try {
      final response = await dio.patch("/calendar/tree", data: dtos.toJson());

      final dynamic body = response.data;
      final Map<String, dynamic> dataTreeDecoration = body["data"];

      final int? statusCode = response.statusCode;
      final String? message = body["message"];

      final TreeDecorationModelResponse decorationsTree =
          TreeDecorationModelResponse.fromJson(dataTreeDecoration);

      return ResponseApi(
        statusCode: statusCode,
        message: message,
        data: decorationsTree,
      );
    } on DioException catch (e) {
      throw ErrorHandling.mapDioException(e);
    } on TypeError catch (_) {
      throw ErrorHandling.typeError();
    } on FormatException catch (e) {
      throw ErrorHandling.typeError(details: e.message);
    }
  }
}
