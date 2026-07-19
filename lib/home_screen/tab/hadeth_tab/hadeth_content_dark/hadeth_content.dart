import 'package:flutter/material.dart';
import 'package:islamiapp1/model/hadeth.dart';
import 'package:islamiapp1/model/hadeth_args.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class HadethContentDark extends StatefulWidget {
  static const String routName = 'Hadeth_ Dark';
  static HadethModel? hadethModel;

  const HadethContentDark({super.key});

  @override
  State<HadethContentDark> createState() => _HadethContentDarkState();
}

class _HadethContentDarkState extends State<HadethContentDark> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var args = ModalRoute.of(context)?.settings.arguments as HadethArgs;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      appBar: AppBar(
        foregroundColor: AppColor.goldColor,
        backgroundColor: AppColor.blackColor,
        centerTitle: true,
        title: Text('hadeth ${args.index}'),
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(width * 0.02),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(AppAssets.backgrLeft),
                  Expanded(
                    child: Text(
                      '${args.hadethModel2?.title}',
                      style: AppStyle.bold24Gold,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Image.asset(AppAssets.backgrRight),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(width * 0.02),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.11),
                    Text(
                      '${args.hadethModel2?.content}',
                      style: AppStyle.bold20Gold,
                      textAlign: TextAlign.center,
                    ),

                    Image.asset(AppAssets.backgrBotom),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
