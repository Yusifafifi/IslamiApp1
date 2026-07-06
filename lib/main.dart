import 'package:flutter/material.dart';
import 'package:islamiapp1/home_screen/home_screen.dart';
import 'package:islamiapp1/intro_screen/introduction_screen.dart';

void main() {
  runApp(IslamiApp());
}

class IslamiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: IntroApp.routName,
      routes: {
        HomeScreen.routName: (context) => HomeScreen(),
        IntroApp.routName: (context) => IntroApp(),
      },
    );
  }
}
