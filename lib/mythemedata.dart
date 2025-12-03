import 'package:flutter/material.dart';
import 'package:quranapp/appcolors.dart';

class MythemeData {
  static final ThemeData lightmode = ThemeData(
    primaryColor: AppColors.primarylightcolor,
    canvasColor: AppColors.primarylightcolor,
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      iconTheme: IconThemeData(color: AppColors.blackcolor),
      elevation: 0,
      centerTitle: true,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: AppColors.blackcolor,
      unselectedItemColor: AppColors.whitecolor,
      backgroundColor: AppColors.primarylightcolor,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(
        color: AppColors.blackcolor,
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
      bodyMedium: TextStyle(
        color: AppColors.blackcolor,
        fontSize: 25,
        fontWeight: FontWeight.w700,
      ),
      bodySmall: TextStyle(
        color: AppColors.blackcolor,
        fontSize: 25,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: AppColors.blackcolor,
        fontSize: 20,
        fontWeight: FontWeight.w400,
      ),
    ),
  );
}
