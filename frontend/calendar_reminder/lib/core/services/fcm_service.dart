import 'package:firebase_messaging/firebase_messaging.dart';

class FcmService {
  final _messaging = FirebaseMessaging.instance;

  Future<String?> getTokenFCM() async {
    final settings = await _messaging.requestPermission();
    if (settings.authorizationStatus == AuthorizationStatus.denied) return null;
    return _messaging.getToken();
  }

  Stream<String> get onRefreshTokenFCM => _messaging.onTokenRefresh;

  Future<void> deleteTokenFCM() => _messaging.deleteToken();
}
