import 'package:cat_breed/models/navigation_entry_model.dart';
import 'package:cat_breed/utils/navigation/navigation_entries.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

int currentBottomNavigationIndex = 0;

/// A utility class for building and managing the bottom navigation bar.
///
/// This class handles the rendering of the `BottomNavigationBar` and
/// provides helper methods for creating navigation bar items
/// and determining the current selected index.
class NavigationBarUtils {
  /// Builds the bottom navigation bar widget.
  ///
  /// The navigation bar uses entries from [NavigationEntries.getNavigationEntries()]
  /// and updates navigation based on the selected index.
  ///
  /// [context] is required to handle navigation and theme access.
  Widget? buildBottomNavigation({required BuildContext context}) {
    final navigationEntries = NavigationEntries.getNavigationEntries();
    final currentNavIndex = _getNavEntryIndex(context);

    return Theme(
      data: ThemeData(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        selectedItemColor: AppTheme.blackRM,
        unselectedItemColor: AppTheme.secondaryText,
        backgroundColor: AppTheme.white,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        selectedIconTheme: const IconThemeData(size: 22),
        unselectedIconTheme: const IconThemeData(size: 22),
        showUnselectedLabels: true,
        currentIndex: currentNavIndex,
        useLegacyColorScheme: false,
        elevation: 0,
        mouseCursor: SystemMouseCursors.basic,
        onTap: (next) => navigationEntries[next].callNavigation(context),
        type: BottomNavigationBarType.fixed,
        items:
            navigationEntries
                .asMap()
                .entries
                .map(
                  (MapEntry<int, NavigationEntry> navigationEntry) =>
                      _buildNavigationBarItem(
                        context: context,
                        index: navigationEntry.key,
                        currentIndex: currentNavIndex,
                        entry: navigationEntry.value,
                      ),
                )
                .toList(),
      ),
    );
  }

  /// Builds a single navigation bar item.
  ///
  /// [context] is used for theme and navigation access.
  /// [index] is the position of the item in the navigation bar.
  /// [entry] contains the configuration for the navigation entry.
  /// [currentIndex] is the currently selected navigation index.
  BottomNavigationBarItem _buildNavigationBarItem({
    required BuildContext context,
    required int index,
    required NavigationEntry entry,
    required int currentIndex,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          child:
              currentIndex == index ? entry.selectedIcon : entry.unselectedIcon,
        ),
      ),
      label: entry.title,
    );
  }

  /// Determines the currently selected navigation index based on the route.
  ///
  /// [context] is required to access the current route via `GoRouter`.
  /// Returns the index of the matching navigation entry.
  int _getNavEntryIndex(BuildContext context) {
    final navigationEntries = NavigationEntries.getNavigationEntries();

    final navEntry =
        navigationEntries
            .where(
              (entry) => GoRouter.of(
                context,
              ).state.fullPath!.startsWith(entry.route?.path ?? '-'),
            )
            .firstOrNull;

    if (navEntry == null) {
      return navigationEntries.length - 1;
    }

    return navigationEntries.indexOf(navEntry);
  }
}
