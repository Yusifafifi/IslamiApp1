import 'package:flutter/material.dart';
import 'package:islamiapp1/model/quran_resourses.dart';
import 'package:provider/provider.dart';

import '../../../../ provider/most_resent_provider.dart';
import '../../../../utils/app_assets.dart' show AppAssets;
import '../../../../utils/app_color.dart';
import '../../../../utils/styleapp.dart';

class MostRecentWidget extends StatefulWidget {
  const MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {
  late MostResentProvider mostResentProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) => mostResentProvider.readMostRecent(),
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    mostResentProvider = Provider.of<MostResentProvider>(context);
    return Visibility(
      visible: mostResentProvider.mostRecentList.isNotEmpty,
      child: Column(
        spacing: height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                          Text(
                            QuranResources.suraNameEn[mostResentProvider
                                .mostRecentList[index]],
                            style: AppStyle.bold24Black,
                          ),
                          Text(
                            QuranResources.suraNameAr[mostResentProvider
                                .mostRecentList[index]],
                            style: AppStyle.bold24Black,
                          ),
                          Text(
                            '${QuranResources.ayaNumber[mostResentProvider.mostRecentList[index]]} Verses ',
                            style: AppStyle.bold14Black,
                          ),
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
              itemCount: mostResentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
