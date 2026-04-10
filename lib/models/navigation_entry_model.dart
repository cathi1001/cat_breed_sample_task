import 'package:cat_breed/models/route_definition.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

/// Represents a single navigation entry in the app's navigation structure.
///
/// This can correspond to an item in a bottom navigation bar or any other
/// navigable element in the application. Each entry may either navigate
/// to a defined [RouteDefinition] or execute a custom callback.
class NavigationEntry {
  final String title;
  final FaIcon selectedIcon;
  final FaIcon unselectedIcon;
  final bool transform;
  final Function(BuildContext context)? onNavigation;
  final RouteDefinition? route;
  final bool inBottomNav;

  /// Creates a new [NavigationEntry].
  ///
  /// [title], [selectedIcon], [unselectedIcon], [inBottomNav], and [route]
  /// are required. [transform] defaults to false.
  NavigationEntry({
    required this.title,
    required this.selectedIcon,
    required this.unselectedIcon,
    required this.inBottomNav,
    this.onNavigation,
    this.transform = false,
    required this.route,
  });

  /// Executes the navigation logic for this entry.
  ///
  /// If a [route] is defined, navigates to the route using GoRouter.
  /// If the route is `/map`, resets relevant [AppCubit] and [MapCubit] state
  /// before navigating. Otherwise, if [onNavigation] is provided, it is executed.
  ///
  /// Throws an [Exception] if both [route] and [onNavigation] are null.
  void callNavigation(BuildContext context) {
    if (route == null && onNavigation == null) {
      throw Exception('Route and onNavigation can not be both null');
    }

    if (route != null) {
      context.go(route!.path);
    } else {
      onNavigation!(context);
    }
  }
}
