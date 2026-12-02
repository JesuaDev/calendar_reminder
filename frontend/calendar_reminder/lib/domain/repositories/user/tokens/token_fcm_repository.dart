import 'package:calendar_reminder/core/api/response/response_api.dart';

abstract class TokenFcmRepository {
  Future<ResponseApi> toSaveUpdate({String? fcm, String? idUser});
}
