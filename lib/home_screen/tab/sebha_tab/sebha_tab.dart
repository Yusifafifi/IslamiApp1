import 'package:flutter/material.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/styleapp.dart';

class SebhaTab extends StatefulWidget {
  SebhaTab({super.key});

  double turns = 0;
  int count = 0;
  int courantIndex = 0;

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

List<String> azkarList = [
  "سبحان الله ",
  "الحمد لله",
  "لا اله الا الله",
  "الله اكبر",
  "سبحان الله وبحمده",
  "استغفر الله",
];

class _SebhaTabState extends State<SebhaTab> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'سَبِّحِ اسْمَ رَبِّكَ الأعلى ',
              style: AppStyle.sebhaTitle,
              textAlign: TextAlign.center,
            ),
          ),
          Stack(
            alignment: AlignmentGeometry.center,
            children: [
              Column(
                children: [
                  Image.asset(AppAssets.sebhaCo),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.turns += 1 / 20;
                        widget.count++;
                        zekrSebha();
                      });
                    },
                    child: AnimatedRotation(
                      duration: Duration(microseconds: 300),
                      turns: widget.turns,
                      child: Image.asset(AppAssets.sebhaIcon),
                    ),
                  ),
                ],
              ),

              Column(
                children: [
                  SizedBox(height: height * 0.08),
                  Text(
                    azkarList[widget.courantIndex],
                    style: AppStyle.sebhaTitle,
                  ),

                  Text("${widget.count}", style: AppStyle.sebhaTitle),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void zekrSebha() {
    if (widget.count == 33) {
      widget.count = 0;
      widget.courantIndex++;
      if (widget.courantIndex >= azkarList.length) {
        widget.courantIndex = 0;
      }
    }
  }
}
