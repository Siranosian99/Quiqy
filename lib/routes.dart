import 'package:go_router/go_router.dart';
import 'package:quiqy/screens/question_screen.dart';
import 'package:quiqy/screens/start_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', name: '/', builder: (context, state) => StartScreen()),
    GoRoute(
      path: '/quizScreen',
      name: 'quizScreen',
      builder: (context, state) => QuestionScreen(),
    ),
    // GoRoute(
    //   path: '/settings',
    //   name: 'settings',
    //   builder: (context, state) => SettingsScreen(),
    // ),
    //
  ],
);