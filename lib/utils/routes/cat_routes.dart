import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';
import 'package:cat_breed/views/cat/single_cat_view.dart';
import 'package:go_router/go_router.dart';

class CatRoutes {
  static final routes = [
    GoRoute(
      path: 'cat/cat-page/details',
      name: 'catDetails',
      builder: (context, state) {
        final cat = state.extra! as CatWithImageInterface;
        final url = state.uri.queryParameters['url'] ?? '';

        return SingleCatView(cat: cat, url: url);
      },
    ),
  ];
}
