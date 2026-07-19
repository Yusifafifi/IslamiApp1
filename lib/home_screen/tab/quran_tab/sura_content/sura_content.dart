import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamiapp1/%20provider/most_resent_provider.dart';
import 'package:islamiapp1/model/quran_resourses.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';
import 'package:islamiapp1/utils/styleapp.dart';
import 'package:provider/provider.dart';

class SuraContent extends StatefulWidget {
  static const String routName = 'sura';

  SuraContent({super.key});

  @override
  State<SuraContent> createState() => _SuraContentState();
}

class _SuraContentState extends State<SuraContent> {
  String versed = '';
  late MostResentProvider mostResentProvider;

  @override
  Widget build(BuildContext context) {
    mostResentProvider = Provider.of<MostResentProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (versed.isEmpty) {
      readFile(index);
    }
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
                Expanded(child: versed.isEmpty ?
                Center(child: CircularProgressIndicator(
                  color: AppColor.goldColor,)) :
                SingleChildScrollView(
                  child: Text(versed,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: AppStyle.bold20Gold),
                )),
                Image.asset(AppAssets.backgrBotom),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void readFile(int index) async {
    String fileContent = await rootBundle.loadString(
        'assets/files/quran/${index + 1}.txt');
    List <String> lines = fileContent.split('\n');
    for (int i = 0; i < lines.length; i ++) {
      lines[i] += '(${i + 1})';
    }
    versed = lines.join(' ');
    // versed = lines ;
    setState(() {});
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostResentProvider.readMostRecent();
  }
}
