import 'package:flutter/material.dart';

import 'palete.dart';

class AppTheme {
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.light,
    badgeTheme: BadgeThemeData(backgroundColor: AppColors.crimson400),
    scaffoldBackgroundColor: Color(0xffF2F3F8),
    iconTheme: IconThemeData(color: AppColors.grey700),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.crimson400,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      hintStyle: TextStyle(color: AppColors.hintColor),
      enabledBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.transparent),
      ),
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.transparent),
      ),
    ),
  );
}
