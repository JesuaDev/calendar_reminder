import 'package:calendar_reminder/infraestructure/repositories/user/tokens/token_fcm_repository_impl.dart';
import 'package:calendar_reminder/presentation/provider/features/auth/infraestructure/datasources/token_fcm_datasource_impl_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final tokenFCMRepositoryImplProvider = Provider<TokenFcmRepositoryImpl>((ref) {
  final datasource = ref.watch(tokenFCMDatasourceImplProvider);
  return TokenFcmRepositoryImpl(datasource: datasource);
});
