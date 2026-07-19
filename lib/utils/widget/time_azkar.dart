import 'package:flutter/material.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class TimeAzkar extends StatelessWidget {
  String text;
  String image;

  TimeAzkar({super.key, required this.text, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColor.goldColor),
      ),
      child: Column(
        children: [
          Image.asset(image),
          Text(text, style: AppStyle.bold20Withe),
        ],
      ),
    );
  }
}
