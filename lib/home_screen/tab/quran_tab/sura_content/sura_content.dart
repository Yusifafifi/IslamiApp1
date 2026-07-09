import 'package:flutter/material.dart';
import 'package:islamiapp1/model/quran_resourses.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class SuraContent extends StatelessWidget {
  static const String routName = 'sura';

  const SuraContent({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    return Scaffold(
      backgroundColor: AppColor.blackColor,
      appBar: AppBar(
        foregroundColor: AppColor.goldColor,
        backgroundColor: AppColor.blackColor,
        centerTitle: true,
        title: Text(QuranResources.suraNameEn[index]),
      ),
      body: Padding(
        padding: EdgeInsets.all(width * 0.04),
        child: Stack(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.backgrLeft),
                Text(
                  QuranResources.suraNameAr[index],
                  style: AppStyle.bold24Gold,
                ),
                Image.asset(AppAssets.backgrRight),
              ],
            ),
            Column(
              children: [
                SizedBox(height: height * 0.11),
                Expanded(child: Container()),
                Image.asset(AppAssets.backgrBotom),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
