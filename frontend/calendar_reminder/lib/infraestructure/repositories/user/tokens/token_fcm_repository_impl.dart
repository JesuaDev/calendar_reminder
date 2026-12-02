import 'package:calendar_reminder/core/api/response/response_api.dart';
import 'package:calendar_reminder/domain/datasources/user/tokens/token_fcm_datasource.dart';
import 'package:calendar_reminder/domain/repositories/user/tokens/token_fcm_repository.dart';

class TokenFcmRepositoryImpl implements TokenFcmRepository {
  final TokenFcmDatasource datasource;

  TokenFcmRepositoryImpl({required this.datasource});

  @override
  Future<ResponseApi> toSaveUpdate({String? fcm, String? idUser}) async {
    return await datasource.toSaveUpdate(fcm: fcm, idUser: idUser);
  }
}
