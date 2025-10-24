import 'package:go_router/go_router.dart';
import '../grade_calculator/views/grade_calculator_page.dart';

class AppRouter {
  static const String home = '/';

  static final GoRouter router = GoRouter(
    initialLocation: home,
    routes: [
      GoRoute(
        path: home,
        builder: (context, state) => const GradeCalculatorPage(),
      ),
    ],
  );
}