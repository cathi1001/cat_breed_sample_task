import 'package:cat_breed/models/cat/cat_model.dart';
import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';
import 'package:cat_breed/models/route_definition.dart';
import 'package:cat_breed/views/cat/cat_breed_list.dart';
import 'package:cat_breed/views/cat/single_cat_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class CoreRoutes {
  static const String _basePath = '/';

  static final RouteDefinition catRoute = RouteDefinition(
    path: '${_basePath}cats',
  );

  static final routes = [
    GoRoute(path: '/', redirect: (_, __) => '/cats'),
    GoRoute(
      path: catRoute.path,
      name: '/cats',
      pageBuilder: (context, state) {
        return noTransitionBuilder(state, '/cats', CatBreedList());
      },
    ),
    GoRoute(
      path: '/cats/cat-page',
      name: 'catDetails',
      builder: (context, state) {
        final cat = state.extra as CatWithImageInterface;
        final url = state.uri.queryParameters['url'] ?? '';

        return SingleCatView(cat: cat, url: url);
      },
    ),
  ];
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
  transitionsBuilder: (_, __, ___, Widget child) => child,
);
