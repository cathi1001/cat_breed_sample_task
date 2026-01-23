import 'package:cat_breed/utils/navigation/navigation_bar_util.dart';
import 'package:cat_breed/utils/theme/constants.dart';
import 'package:cat_breed/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BaseView extends StatelessWidget {
  final Widget body;
  final String title;
  final bool automaticallyImplyLeading;
  final NavigationBarUtils navigationBarUtils = NavigationBarUtils();
  final int currentIndex = currentBottomNavigationIndex;
  final bool showBottomNavigationBar;
  final bool showAppBar;
  final Color? backgroundColor;

   BaseView({
    super.key,
    required this.body,
    required this.title,
    required this.automaticallyImplyLeading,
     this.showBottomNavigationBar = true,
    required this.showAppBar,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar:
          showAppBar
              ? AppBarWidget(
                title: title,
                automaticallyImplyLeading: automaticallyImplyLeading,
              )
              : null,
      bottomNavigationBar: showBottomNavigationBar
          ? navigationBarUtils.buildBottomNavigation(
        context: context,
      )
          : null,
      body: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? AppTheme.greyBackground,
          border: const Border(
            bottom: BorderSide(color: AppTheme.greyNeutralTertiary),
          ),
        ),
        child: body,
      ),
    );
  }
}

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool automaticallyImplyLeading;

  const AppBarWidget({
    super.key,
    required this.title,
    required this.automaticallyImplyLeading,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: automaticallyImplyLeading,
      scrolledUnderElevation: 0,
      leading:
          automaticallyImplyLeading
              ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => context.pop(),
              )
              : sizedBoxShrink,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Text(
              title,
              style: AppTheme.regularBoldStyleAppBar.copyWith(),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
      centerTitle: true,
      backgroundColor: AppTheme.white,
      iconTheme: const IconThemeData(color: AppTheme.blackRM),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(36);
}
