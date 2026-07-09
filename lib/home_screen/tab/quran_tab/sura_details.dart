import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islamiapp1/model/quran_resourses.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class SuraDetails extends StatelessWidget {
  final int index;

  const SuraDetails({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Row(
      spacing: width * 0.03,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AppAssets.iconNom),
            Text('${index + 1}', style: AppStyle.bold20Withe),
          ],
        ),
        Column(
          spacing: height * 0.01,
          children: [
            Text(
              '${QuranResources.suraNameEn[index]}',
              style: AppStyle.bold20Withe,
            ),
            Text(
              '${QuranResources.ayaNumber[index]}  Verses  ',
              style: AppStyle.bold14Withe,
            ),
          ],
        ),
        Spacer(),
        Text(
          '${QuranResources.suraNameAr[index]}',
          style: AppStyle.bold20Withe,
        ),
      ],
    );
  }
}
