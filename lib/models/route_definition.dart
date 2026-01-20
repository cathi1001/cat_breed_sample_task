import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

/// Defines a navigable route in the application.
///
/// This class supports hierarchical routes via an optional [parent],
/// and provides methods for navigation using GoRouter.
class RouteDefinition {
  final RouteDefinition? parent;
  final String path;

  RouteDefinition({this.parent, required this.path});

  String get fullPath {
    var path = this.path;

    if (parent != null) {
      path = '${parent!.fullPath}/$path';
    }

    return path;
  }

  /// Navigates to this route using `context.push`.
  ///
  /// [pathParams] are replaced in the path (e.g., `:id` -> value).
  /// [queryParams] are appended as URL query parameters.
  /// [canPushMultiple] prevents pushing the same route multiple times if false.
  void navigatePush({
    required BuildContext context,
    Map<String, String>? pathParams,
    Map<String, String>? queryParams,
    bool canPushMultiple = false,
  }) {
    final navigationPath = _buildNavigationPath(
      context: context,
      pathParams: pathParams,
      queryParams: queryParams,
    );
    if (!canPushMultiple) {
      final routerState = GoRouter.of(context).state;

      if (navigationPath == routerState.matchedLocation) {
        return;
      }
    }

    context.push(navigationPath);
  }

  /// Navigates to this route using `context.go`, replacing the current route.
  ///
  /// [pathParams] are replaced in the path.
  /// [queryParams] are appended as URL query parameters.
  void navigateGo({
    required BuildContext context,
    Map<String, String>? pathParams,
    Map<String, String>? queryParams,
  }) {
    context.go(
      _buildNavigationPath(
        context: context,
        pathParams: pathParams,
        queryParams: queryParams,
      ),
    );
  }

  /// Replaces the current route with this route using `context.replace`.
  ///
  /// [pathParams] are replaced in the path.
  /// [queryParams] are appended as URL query parameters.
  void navigateReplace({
    required BuildContext context,
    Map<String, String>? pathParams,
    Map<String, String>? queryParams,
  }) {
    context.replace(
      _buildNavigationPath(
        context: context,
        pathParams: pathParams,
        queryParams: queryParams,
      ),
    );
  }

  /// Builds the navigation path including path and query parameters.
  ///
  /// Replaces any `:key` placeholders in the path with values from [pathParams].
  /// Appends query parameters from [queryParams] as a query string.
  String _buildNavigationPath({
    required BuildContext context,
    Map<String, String>? pathParams,
    Map<String, String>? queryParams,
  }) {
    var path = fullPath;

    pathParams?.forEach((key, value) => path = path.replaceAll(':$key', value));

    final queryParamsString =
        queryParams?.entries
            .map((entry) => '${entry.key}=${entry.value}')
            .join('&') ??
        '';

    return [path, queryParamsString].where((e) => e.isNotEmpty).join('?');
  }
}
