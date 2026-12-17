import 'package:flutter/material.dart';
import 'package:calendar_reminder/core/theme/app_theme.dart';
import 'package:calendar_reminder/firebase_options.dart';

import 'package:calendar_reminder/helpers/router/go_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:media_kit/media_kit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  initializeDateFormatting('es', null).then((_) {
    runApp(ProviderScope(child: const MainApp()));
  });
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.themeDark,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
