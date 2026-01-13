import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xffFF571F);

  static const white = Colors.white;
  static const black = Colors.black;
  static const gray700 = Color(0xff3F3F50);
  static const slateGray = Color(0xff64748B);
  static const navyGray = Color(0xff2E3651);

  static const yellow = Colors.yellow;
  static const red = Colors.red;
  static ThemeData theme = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: white),
    scaffoldBackgroundColor: white,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.transparent,
    ),

    textTheme: TextTheme(
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: primaryColor,
      ),
      labelMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: gray700,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: black,
      ),
    ),
  );
}
