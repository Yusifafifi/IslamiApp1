import 'package:flutter/material.dart';
import 'package:islamiapp1/%20provider/most_resent_provider.dart';
import 'package:islamiapp1/home_screen/home_screen.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_content/sura_content.dart';
import 'package:islamiapp1/intro_screen/introduction_screen.dart';
import 'package:islamiapp1/utils/app_theme.dart';
import 'package:provider/provider.dart';

import 'home_screen/tab/hadeth_tab/hadeth_content_dark/hadeth_content.dart';

void main() {
  runApp(ChangeNotifierProvider(
      create: (context) => MostResentProvider(),
      child: IslamiApp()));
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
        HadethContentDark.routName: (context) => HadethContentDark(),


      },
    );
  }
}
