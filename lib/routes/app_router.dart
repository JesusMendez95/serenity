import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/home/presentation/screens/home_screen.dart';
import '../features/prototype/presentation/screens/prototype_screen.dart';

abstract final class AppRoutes {
  static const home = '/';
  static const prototype = '/prototype';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.prototype,
        builder: (context, state) => const PrototypeScreen(),
      ),
    ],
  );
});
