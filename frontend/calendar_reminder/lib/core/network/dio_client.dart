import 'package:calendar_reminder/core/network/interceptor/auth_interceptor.dart';
import 'package:calendar_reminder/core/network/tokens_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';

final globalKey = GlobalKey<NavigatorState>();
final appRouter = GoRouter(navigatorKey: globalKey, routes: []);

class DioClient {
  late final Dio dio;

  DioClient(TokensStorage storage) {
    final String apiURL = dotenv.env["API_BACKEND"] ?? 'http://localhost:3000';
    dio = Dio(
      BaseOptions(
        baseUrl: apiURL,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': "application/json"},
      ),
    );

    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        storage: storage,
        onCloseSession: () => appRouter.go('/login'),
      ),
    );

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }
}
