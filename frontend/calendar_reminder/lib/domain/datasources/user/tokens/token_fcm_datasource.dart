import 'package:calendar_reminder/core/api/response/response_api.dart';

abstract class TokenFcmDatasource {
  Future<ResponseApi> toSaveUpdate({String? fcm, String? idUser});
}
