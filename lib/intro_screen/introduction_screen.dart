import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islamiapp1/home_screen/home_screen.dart';

import 'intro_widget.dart';

class IntroApp extends StatefulWidget {
  static const String routName = 'Intro_Screen';

  const IntroApp({super.key});

  @override
  IntroAppState createState() => IntroAppState();
}

class IntroAppState extends State<IntroApp> {
  void _onIntroEnd(BuildContext context) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: Color(0xff202020),
      autoScrollDuration: null,
      globalHeader: Align(
        alignment: Alignment.center,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Image.asset('assets/images/islamilogo.png'),
          ),
        ),
      ),

      pages: [
        PageViewModel(
          title: "",
          bodyWidget: PageIntro(
            text: 'Welcome To Islami',
            imageName: 'welcome',
          ),
        ),

        PageViewModel(
          title: "",
          bodyWidget: PageIntro(
            text: 'Welcome To Islami',
            imageName: 'page2',
            text2: 'We Are Very Exited To Have you In Our  Communty',
          ),
        ),
        PageViewModel(
          title: "",
          bodyWidget: PageIntro(
            text: 'Reading The Quran',
            imageName: 'page3',
            text2: 'Read, and your Lord is the Most Generous',
          ),
        ),
        PageViewModel(
          title: "",
          bodyWidget: PageIntro(
            text: 'Bearish',
            imageName: 'page4',
            text2: 'Praise the name of your Lord, the Most High',
          ),
        ),
      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context),
      // You can override onSkip callback
      showSkipButton: false,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: true,
      back: const Text(
        'Back',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Color(0xffE2BE7F),
        ),
      ),
      // skip: const Text('Back', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16,color: Color(0xffE2BE7F))),
      next: const Text(
        'Next',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Color(0xffE2BE7F),
        ),
      ),
      done: const Text(
        'Finish',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Color(0xffE2BE7F),
        ),
      ),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsPadding: EdgeInsets.all(0),
      controlsMargin: const EdgeInsets.all(0),
      dotsDecorator: const DotsDecorator(
        activeColor: Color(0XFFFFD482),
        size: Size(8.0, 8.0),
        color: Color(0xFF707070),
        activeSize: Size(22.0, 5.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
    );
  }
}

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//
//   void _onBackToIntro(BuildContext context) {
//     Navigator.of(context).pushReplacement(
//       MaterialPageRoute(builder: (_) => const IntroApp()),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Home')),
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             const Text("This is the screen after Introduction"),
//             const SizedBox(height: 16.0),
//             ElevatedButton(
//               onPressed: () => _onBackToIntro(context),
//               child: const Text('Back to Introduction'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
