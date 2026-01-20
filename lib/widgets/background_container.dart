import 'package:cat_breed/utils/theme/theme.dart';
import 'package:flutter/material.dart';

class BackgroundContainer extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;

  const BackgroundContainer({
    super.key,
    required this.child,
    this.backgroundColor = AppTheme.greyNeutralSecondary,
  });

  @override
  Widget build(BuildContext context) =>
      ColoredBox(color: backgroundColor, child: child);
}
