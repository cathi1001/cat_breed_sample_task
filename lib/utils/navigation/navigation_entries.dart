import 'package:cat_breed/models/navigation_entry_model.dart';
import 'package:cat_breed/utils/routes/core_routes.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class NavigationEntries {
  static List<NavigationEntry> getNavigationEntries() => [
    NavigationEntry(
      title: 'bottom-navigation-bar-widget.cats'.tr(),
      selectedIcon: const FaIcon(
        FontAwesomeIcons.cat,
        color: AppTheme.black,
        size: 20,
      ),
      unselectedIcon: const FaIcon(
        FontAwesomeIcons.cat,
        color: AppTheme.secondaryText,
        size: 20,
      ),
      route: CoreRoutes.catRoute,
      transform: true,
      inBottomNav: true,
    ),
    NavigationEntry(
      title: 'bottom-navigation-bar-widget.vote'.tr(),
      selectedIcon: const FaIcon(
        FontAwesomeIcons.crow,
        color: AppTheme.black,
        size: 20,
      ),
      unselectedIcon: const FaIcon(
        FontAwesomeIcons.bookBookmark,
        color: AppTheme.secondaryText,
        size: 20,
      ),
      route: CoreRoutes.catVotingRoute,
      inBottomNav: true,
    ),
  ];
}
