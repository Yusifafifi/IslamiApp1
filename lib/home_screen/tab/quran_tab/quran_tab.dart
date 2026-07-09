import 'package:flutter/material.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_content/sura_content.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_details.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: height * 0.02,
        children: [
          TextField(
            style: TextStyle(color: AppColor.witheColor),
            cursorColor: AppColor.goldColor,
            decoration: InputDecoration(
              enabledBorder: BuildTextFielDecoration(),
              focusedBorder: BuildTextFielDecoration(),
              prefixIcon: Image.asset(
                AppAssets.iconQuran,
                color: AppColor.goldColor,
              ),
              hintText: 'SuraName',
              hintStyle: AppStyle.bold16Withe,
            ),
          ),
          Text('Most Recently ', style: AppStyle.bold16Withe),
          SizedBox(
            height: height * 0.18,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: height * 0.03,
                    vertical: width * 0.02,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColor.goldColor,
                  ),
                  child: Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Al-Anbiya', style: AppStyle.bold24Black),
                          Text('الانبياء', style: AppStyle.bold24Black),
                          Text('112 Verses ', style: AppStyle.bold14Black),
                        ],
                      ),
                      Image.asset(AppAssets.iconMost),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width * 0.02);
              },
              itemCount: 14,
            ),
          ),
          Text('Sura List', style: AppStyle.bold14Withe),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.of(
                      context,
                    ).pushNamed(SuraContent.routName, arguments: index);
                  },

                  child: SuraDetails(index: index),
                );
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: AppColor.witheColor,
                  thickness: 2,
                  endIndent: width * 0.03,
                  indent: width * 0.03,
                );
              },
              itemCount: 114,
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder BuildTextFielDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 2, color: AppColor.goldColor),
    );
  }
}
