import 'package:fitness_app/routes/app_route_paths.dart';
import 'package:go_router/go_router.dart';
import 'package:fitness_app/routes/app_route_names.dart';
import 'package:fitness_app/modules/auth/presentation/views/gender_selection_view.dart';

class GenderSelectionRoute {
  static final String name = AppRouteNames.genderSelection;
  static const String path = AppRoutePaths.genderSelection;

  static GoRoute get route => GoRoute(
    name: name,
    path: path,
    builder: (_, _) => const GenderSelectionView(),
  );
}
