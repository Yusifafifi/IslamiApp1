import 'package:flutter/material.dart';

import '../app_assets.dart';
import '../app_color.dart';
import '../styleapp.dart';

class RadioContent extends StatelessWidget {
  RadioContent({
    super.key,
    required this.text,
    required this.image,
    required this.imagebg,
  });

  String text;
  String image;
  String imagebg;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: AppColor.goldColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          alignment: AlignmentGeometry.bottomCenter,
          children: [
            Column(
              spacing: 6,
              children: [
                SizedBox(height: 8),
                Text(text, style: AppStyle.bold20Black),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 50),
                    IconButton(
                      onPressed: () {},
                      icon: Image.asset(AppAssets.play),
                    ),

                    IconButton(onPressed: () {}, icon: Image.asset(image)),
                  ],
                ),
              ],
            ),
            Image.asset(imagebg, color: AppColor.grayColor),
          ],
        ),
      ),
    );
  }
}
