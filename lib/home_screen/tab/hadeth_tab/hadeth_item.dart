import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp1/home_screen/tab/hadeth_tab/hadeth_content_dark/hadeth_content.dart';
import 'package:islamiapp1/model/hadeth.dart';
import 'package:islamiapp1/model/hadeth_args.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class HadethItem extends StatefulWidget {
  final int index;

  const HadethItem({super.key, required this.index});

  @override
  State<HadethItem> createState() => _HadethItemState();
}

class _HadethItemState extends State<HadethItem> {
  HadethModel? hadethModel1;

  @override
  void initState() {
    super.initState();
    lodeFileHadeth();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(
          HadethContentDark.routName,
          arguments: HadethArgs(
            hadethModel2: hadethModel1,
            index: widget.index,
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: height * 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadiusGeometry.circular(20),
          color: AppColor.goldColor,
        ),
        child: hadethModel1 == null
            ? Center(
                child: CupertinoActivityIndicator(
                  radius: 15,
                  color: AppColor.goldColor,
                ),
              )
            : Column(
                spacing: height * 0.02,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.01,
                      horizontal: width * 0.02,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          width: width * 0.16,
                          AppAssets.backgrLeft,
                          color: AppColor.blackColor,
                        ),
                        Expanded(
                          child: Text(
                            hadethModel1?.title ?? '',
                            style: AppStyle.bold24Black,
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Image.asset(
                          width: width * 0.16,
                          AppAssets.backgrRight,
                          color: AppColor.blackColor,
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: Text(
                      hadethModel1?.content ?? '',
                      style: AppStyle.bold16Black,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Image.asset(
                    AppAssets.backgrBotom,
                    color: AppColor.blackColor,
                  ),
                ],
              ),
      ),
    );
  }

  void lodeFileHadeth() async {
    String contentHadeth = await rootBundle.loadString(
      'assets/files/hadeeth/h${widget.index}.txt',
    );
    String title = contentHadeth.substring(0, contentHadeth.indexOf('\n'));
    String content = contentHadeth.substring(contentHadeth.indexOf('\n') + 1);
    hadethModel1 = HadethModel(title: title, content: content);
    setState(() {});
  }
}
