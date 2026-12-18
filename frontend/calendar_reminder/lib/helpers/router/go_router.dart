import 'package:calendar_reminder/presentation/screens/calendar/season/tree_christmas_scree.dart';
import 'package:calendar_reminder/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  initialLocation: '/${WelcomeAdventCalendar.namePage}',
  routes: [
    GoRoute(
      path: '/${LoginScreen.namePage}',
      name: LoginScreen.namePage,
      builder: (context, state) => LoginScreen(),
    ),

    GoRoute(
      path: '/${HomeScreen.namePage}',
      name: HomeScreen.namePage,
      builder: (context, state) => HomeScreen(),
    ),

    GoRoute(
      path: '/${HomePublicationScreen.namePage}',
      name: HomePublicationScreen.namePage,
      builder: (context, state) => HomePublicationScreen(),
    ),

    GoRoute(
      path: '/${AdventCalendar.namePage}',
      name: AdventCalendar.namePage,
      builder: (context, state) => AdventCalendar(),
    )
,
    GoRoute(
      path: '/${WelcomeAdventCalendar.namePage}',
      name: WelcomeAdventCalendar.namePage,
      builder: (context, state) => WelcomeAdventCalendar(),
    ),

    GoRoute(
      path: '/${TreeChristmasScreen.namePage}',
      name: TreeChristmasScreen.namePage,
      builder: (context, state) => TreeChristmasScreen(),
    ),
    GoRoute(
      path: '/${CouponsScreen.namePage}',
      name: CouponsScreen.namePage,
      builder: (context, state) => CouponsScreen(),
    )

    
  ],
);
