import 'package:flutter/material.dart';
import 'package:sea_trip_app/core/Utils/app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.whiteColor,
      selectedItemColor: AppColors.blueColor,
      unselectedItemColor: AppColors.greyColor,
    ),
  );
}