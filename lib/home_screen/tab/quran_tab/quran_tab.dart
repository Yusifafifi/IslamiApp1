import 'package:flutter/material.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_content/most_recent_widget.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_content/sura_content.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/sura_details.dart';
import 'package:islamiapp1/model/quran_resourses.dart';
import 'package:islamiapp1/shared_preferences_pack/shared_preferences_utils.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(114,
        (index) => index,);

  @override
  Widget build(BuildContext context) {

    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.02,
          children: [
            TextField(
              onChanged: (text) {
                searchSuraName(text);
              },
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
            MostRecentWidget(),
            Text('Sura List', style: AppStyle.bold14Withe),
            filterList.isEmpty ?
            Center(
                child: Text('No Item Sura Found', style: AppStyle.bold24Gold,))
                : ListView.separated(
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    saveLastSuraIndex(filterList[index]);
                    Navigator.of(context,
                    ).pushNamed(
                        SuraContent.routName, arguments: filterList[index]);
                  },
                  child: SuraDetails(index: filterList[index]),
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
              itemCount: filterList.length,
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder BuildTextFielDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(width: 2, color: AppColor.goldColor),
    );
  }

  void searchSuraName(String suraName) {
    List<int> suraFindIndex = [];
    for (int i = 0; i < QuranResources.suraNameEn.length; i++) {
      if (QuranResources.suraNameEn[i].toLowerCase().contains(
          suraName.toLowerCase())) {
        suraFindIndex.add(i);
      }
      if (QuranResources.suraNameAr[i].contains(suraName)) {
        suraFindIndex.add(i);
      }
    }
    filterList = suraFindIndex;
    setState(() {

    });
  }
}
