import 'package:flutter/cupertino.dart';

class PageIntro extends StatelessWidget {
  String imageName;

  String text;

  String text2;

  PageIntro({required this.text, required this.imageName, this.text2 = ''});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.17),
        Image.asset('assets/images/$imageName.png', height: 300),
        SizedBox(height: 20),
        Text(
          '$text',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xffE2BE7F),
          ),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        Text(
          '$text2',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xffE2BE7F),
          ),
        ),
      ],
    );
  }
}
