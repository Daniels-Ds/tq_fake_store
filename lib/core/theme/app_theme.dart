import 'package:flutter/material.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent),
    scaffoldBackgroundColor: AppColor.backgroundColor,
    brightness: Brightness.light,
    cardTheme: CardThemeData(color: AppColor.backgroundColor, elevation: 0.5),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(30),
          ),
        ),
        backgroundColor: WidgetStatePropertyAll(AppColor.buttonBackgroundColor),
        foregroundColor: WidgetStatePropertyAll(AppColor.foregroundColor),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColor.buttonBackgroundColor,
      foregroundColor: AppColor.foregroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
  );
}
