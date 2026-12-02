import 'package:calendar_reminder/infraestructure/datasources/user/tokens/token_fcm_datasource_impl.dart';
import 'package:calendar_reminder/presentation/provider/config/network/dio/dio_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenFCMDatasourceImplProvider = Provider<TokenFcmDatasourceImpl>((ref) {
  final dio = ref.watch(dioProvider);
  return TokenFcmDatasourceImpl(dio: dio);
});
