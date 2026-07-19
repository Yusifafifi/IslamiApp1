import 'package:flutter/material.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';
import 'package:islamiapp1/utils/widget/radio_content.dart';

class RadioTab extends StatefulWidget {
  RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.transparent,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: Column(
          children: [
            Row(
              spacing: 3,
              children: [RadioTap('Radio', 0), RadioTap('Reciters', 1)],
            ),
            RadioContent(
              image: AppAssets.sounde,
              text: 'Radio Ibrahim Al-Akdar',
              imagebg: AppAssets.backgrBotom,
            ),
            RadioContent(
              image: AppAssets.noSound,
              text: 'Radio Al-Qaria Yassen',
              imagebg: AppAssets.bgRadio,
            ),
            RadioContent(
              image: AppAssets.sounde,
              text: 'Radio Ahmed Al-trabulsi',
              imagebg: AppAssets.backgrBotom,
            ),
            RadioContent(
              image: AppAssets.sounde,
              text: 'Radio Addokali Mohammad Alalim',
              imagebg: AppAssets.backgrBotom,
            ),
          ],
        ),
      ),
    );
  }

  Widget RadioTap(String text, int index) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.height;
    final bool isSelected = selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () {
          selectedIndex = index;
          setState(() {});
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: height * 0.01),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isSelected ? AppColor.goldColor : AppColor.blackColor,
          ),
          child: Text(
            text,
            style: isSelected ? AppStyle.bold16Black : AppStyle.bold16Withe,
          ),
        ),
      ),
    );
  }
}
