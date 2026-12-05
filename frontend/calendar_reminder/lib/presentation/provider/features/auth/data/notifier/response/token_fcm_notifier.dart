import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:calendar_reminder/core/api/response/error_response.dart';
import 'package:calendar_reminder/core/services/fcm_service.dart';
import 'package:calendar_reminder/presentation/provider/features/auth/data/state/response/fcm_state.dart';
import 'package:calendar_reminder/presentation/provider/features/auth/infraestructure/repositories/token_fcm_repository_impl_provider.dart';

final tokenFCMNotifierProvider = NotifierProvider<TokenFcmNotifier, FcmState>(
  TokenFcmNotifier.new,
);

class TokenFcmNotifier extends Notifier<FcmState> {
  @override
  FcmState build() => FcmState();

  Future<void> saveUpdateTokenFCM({String? idUser}) async {
    try {
      final tokenFCM = await FcmService().getTokenFCM();

      final repository = ref.read(tokenFCMRepositoryImplProvider);
      final response = await repository.toSaveUpdate(
        fcm: tokenFCM,
        idUser: idUser,
      );

      state = state.copyWith(
        statusCode: response.statusCode,
        message: response.message,
      );
    } on ErrorEntity catch (e, st) {
      debugPrint("ERROR: $e");
      debugPrint("Error details $st");
      state = state.copyWith(
        error: ErrorEntity(
          statusCode: e.statusCode,
          message: e.message,
          details: e.details,
        ),
      );
    }
  }
}
