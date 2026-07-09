import 'package:flutter/material.dart';
import 'package:islamiapp1/home_screen/home_screen.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_content/sura_content.dart';
import 'package:islamiapp1/intro_screen/introduction_screen.dart';
import 'package:islamiapp1/utils/app_theme.dart';

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: IntroApp.routName,
      darkTheme: AppTheme.themeDark,
      themeMode: ThemeMode.dark,
      routes: {
        IntroApp.routName: (context) => IntroApp(),
        HomeScreen.routName: (context) => HomeScreen(),
        SuraContent.routName: (context) => SuraContent(),
      },
    );
  }
}
