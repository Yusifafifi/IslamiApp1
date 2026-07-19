import 'package:flutter/material.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class AppTheme {
  static ThemeData themeDark = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColor.goldColor,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColor.witheColor,
      unselectedItemColor: AppColor.blackColor,
      showUnselectedLabels: false,
      selectedLabelStyle: AppStyle.bold12Withe,
    ),
  );
}
