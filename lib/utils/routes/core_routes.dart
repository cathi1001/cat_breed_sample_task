import 'package:cat_breed/main.dart';
import 'package:cat_breed/models/cat/cat_model.dart';
import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';
import 'package:cat_breed/models/route_definition.dart';
import 'package:cat_breed/utils/routes/cat_routes.dart';
import 'package:cat_breed/views/cat/cat_breed_list.dart';
import 'package:cat_breed/views/cat/cat_voting.dart';
import 'package:cat_breed/views/cat/single_cat_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class CoreRoutes {
  static const String _basePath = '/';

  static final RouteDefinition catRoute = RouteDefinition(
    path: '${_basePath}cats',
  );

  static final RouteDefinition catVotingRoute = RouteDefinition(
    path: '${_basePath}cats/voting',
  );

  static final routes = [
    GoRoute(path: '/', redirect: (_, __) => '/cats'),
    GoRoute(
      path: catRoute.path,
      name: '/cats',
      pageBuilder: (context, state) {
        return noTransitionBuilder(state, '/cats', const CatBreedList());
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

    GoRoute(
      path: '/cats/voting',
      name: 'catVoting',
      builder: (context, state) {

        return const CatVoting();
      },
    ),
  ];

  static final catRouterBranch = GoRoute(
    path: '/cat',
    name: '/cat',
    parentNavigatorKey: shellNavigatorKey,
    pageBuilder: (context, state) => CustomTransitionPage(
      key: state.pageKey,
      child: SingleCatView(
        cat: CatWithImageInterface(CatModel(id: ''), 'imageUrl')
      ),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    ),
    routes: [...CatRoutes.routes],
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
  transitionsBuilder: (_, __, ___, Widget child) => child,
);
