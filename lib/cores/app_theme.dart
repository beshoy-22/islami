import 'package:flutter/material.dart';
import 'package:islami_app/cores/app_styles.dart';
import 'package:islami_app/cores/app_colors.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.blackColor,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColors.primaryColor),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedLabelStyle: AppStyles.bold12white,
      selectedItemColor: AppColors.whiteColor,
      unselectedItemColor: Colors.black,
    ),
  );
}
