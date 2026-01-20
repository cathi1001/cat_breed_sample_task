import 'package:cat_breed/utils/routes/core_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

import '../main.dart';

class RouterUtils {
  final router = GoRouter(
    initialLocation: '/',
    navigatorKey: rootNavigatorKey,
    routes: [
      ...CoreRoutes.routes,
      ShellRoute(
        pageBuilder: (context, state, child) {
          return noTransitionBuilder(state, '', child);
        },
        navigatorKey: shellNavigatorKey,
        routes: [
          GoRoute(
            path: '/dummy',
            builder: (context, state) => const SizedBox.shrink(),
          ),
        ],
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) async {
      return null;
    },
  );
}

CustomTransitionPage noTransitionBuilder(
  GoRouterState state,
  String? name,
  Widget child,
) => CustomTransitionPage<void>(
  key: state.pageKey,
  name: name ?? '',
  child: child,
  transitionDuration: const Duration(milliseconds: 150),
  reverseTransitionDuration: const Duration(milliseconds: 150),
  transitionsBuilder: (context, animation, secondaryAnimation, child) {
    return FadeTransition(opacity: animation, child: child);
  },
);
