import 'package:flutter/material.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class TimeWidget extends StatelessWidget {
  TimeWidget({
    super.key,
    required this.text,
    required this.date,
    required this.style,
    this.isStar = false,
  });

  String text;
  String date;
  TextStyle style;
  bool isStar = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isStar
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(text, style: AppStyle.bold20Withe),
        Text(date, style: style),
      ],
    );
  }
}
