import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color greyBluePrimary = Color(0xffa7b6bd);
  static const Color greyBlueSecondary = Color(0xffdadfe2);
  static const Color greyNeutralPrimary = Color(0xffb0b0b0);
  static const Color greyNeutralSecondary = Color(0xffefefef);
  static const Color greyOne = Color(0xfff6f6f6);
  static const Color greyTwo = Color(0xffe8e8e8);
  static const Color greyBorderOne = Color(0xffe6e6e6);
  static const Color blackRM = Color(0xff1d1d1d);
  static const Color white = Color(0xffffffff);
  static const Color greyBackground = Color(0xffe0e0e0);
  static const Color greyNeutralTertiary = Color(0xffd9d9d9);
  static const Color greyNeutralInputColor = Color(0xfffdfdfd);
  static const Color secondaryText = Color(0xff767a80);
  static const Color greyNeutralSecondaryWithOpacity = Color.fromARGB(
    128,
    239,
    239,
    239,
  );
  static const Color black = Color(0xff000000);
  static const Color black26 = Color(0x42000000);
  static const Color purplePrimary = Color(0xff9747ff);
  static const Color yellowPrimary = Color(0xffffcd29);
  static const Color redPrimary = Color(0xffcc5b5b);
  static const Color redSecondary = Color(0xffd59f9f);
  static const Color transparent = Color(0x00000000);

  static const String defaultFontFamily = 'OpenReg';

  static const TextStyle regularTextStyle = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w400,
  );
  static const TextStyle regularBoldStyle = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w700,
  );
  static const TextStyle regularBoldStyleAppBar = TextStyle(
    color: black,
    fontSize: 30,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w700,
  );
  static const TextStyle regularTextExtraBold = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w800,
  );
  static const TextStyle regularTextStyleLight = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w300,
  );
  static const TextStyle regularTextStyleMedium = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w500,
  );
  static const TextStyle regularTextStyleSemiBold = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenReg',
    fontWeight: FontWeight.w600,
  );

  static const TextStyle regularTextStyleLightItalic = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenItl',
    fontWeight: FontWeight.w300,
  );

  static const TextStyle regularTextStyleItalic = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenItl',
    fontWeight: FontWeight.w400,
  );

  static const TextStyle regularTextStyleMediumItalic = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenItl',
    fontWeight: FontWeight.w500,
  );
  static const TextStyle regularTextStyleSemiBoldItalic = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenItl',
    fontWeight: FontWeight.w600,
  );
  static const TextStyle regularBoldStyleItalic = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenItl',
    fontWeight: FontWeight.w700,
  );
  static const TextStyle regularTextExtraBoldItalic = TextStyle(
    color: black,
    fontSize: 14,
    fontFamily: 'OpenItl',
    fontWeight: FontWeight.w800,
  );

  static const TextTheme defaultTextTheme = TextTheme(
    headlineLarge: regularBoldStyle,
    headlineMedium: regularTextStyleSemiBold,
    bodyMedium: TextStyle(
      color: black,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      fontFamily: defaultFontFamily,
    ),
  );

  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: greyNeutralSecondary,
    appBarTheme: const AppBarTheme(
      color: black,
      iconTheme: IconThemeData(color: greyBlueSecondary),
    ),
    textTheme: defaultTextTheme,
  );
}
