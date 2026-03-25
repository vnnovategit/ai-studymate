import 'package:flutter/material.dart';

import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/signup_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../screens/flashcards_screen.dart';
import '../screens/quiz_screen.dart';
import '../screens/summary_screen.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case AppRoutes.summary:
        return MaterialPageRoute(builder: (_) => const SummaryScreen());
      case AppRoutes.quiz:
        return MaterialPageRoute(builder: (_) => const QuizScreen());
      case AppRoutes.flashcards:
        return MaterialPageRoute(builder: (_) => const FlashcardsScreen());
      case AppRoutes.home:
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
