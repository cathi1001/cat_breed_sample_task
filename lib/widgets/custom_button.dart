import 'package:cat_breed/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// A customizable button widget with optional border and animated press effect.
///
/// The button displays [text] centered, supports custom colors, border radius,
/// padding, and triggers [onPressed] when tapped.
class CustomImageButton extends StatelessWidget {
  final VoidCallback onPressed;

  final Color buttonColor;
  final FaIcon buttonIcon;
  final bool setBorder;
  final Color broderColor;
  final double borderRadius;
  final double paddingHorizontal;
  final double paddingVertical;

  /// Creates a [CustomImageButton] with customizable text, colors, border, padding, and corner radius.
  ///
  /// Example usage:
  /// ```dart
  /// CustomButton(
  ///   onPressed: () { print('Button pressed'); },
  ///   text: 'Click Me',
  ///   buttonColor: Colors.blue,
  ///   textColor: Colors.white,
  /// )
  /// ```
  const CustomImageButton(
      {super.key,
        required this.onPressed,
        required this.buttonIcon,
        required this.buttonColor,
        this.setBorder = false,
        this.borderRadius = 18,
        this.paddingHorizontal = 2,
        this.paddingVertical = 8,
        this.broderColor = AppTheme.transparent});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
            vertical: paddingVertical, horizontal: paddingHorizontal),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: buttonColor,
          border: setBorder
              ? Border.all(
            color: broderColor,
            width: 2,
          )
              : null,
        ),
        child: buttonIcon
      ),
    );
  }
}
