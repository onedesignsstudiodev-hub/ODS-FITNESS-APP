import 'package:go_router/go_router.dart';
import 'package:fitness_app/routes/app_route_paths.dart';
import 'package:fitness_app/modules/auth/presentation/routes/gender_selection_route.dart';
import 'package:fitness_app/modules/auth/presentation/routes/login_route.dart';
import 'package:fitness_app/modules/auth/presentation/routes/register_route.dart';
import 'package:fitness_app/modules/onboarding/presentation/routes/onboarding_route.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutePaths.onboarding,
    routes: <RouteBase>[
      OnboardingRoute.route,
      LoginRoute.route,
      RegisterRoute.route,
      GenderSelectionRoute.route,
    ],
  );
}
