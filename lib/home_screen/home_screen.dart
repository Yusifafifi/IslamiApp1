import 'package:flutter/material.dart';
import 'package:islamiapp1/home_screen/tab/hadeth_tab/hadeth_tab.dart';
import 'package:islamiapp1/home_screen/tab/quran_tab/quran_tab.dart';
import 'package:islamiapp1/home_screen/tab/radio_tab/radio_tab.dart';
import 'package:islamiapp1/home_screen/tab/sebha_tab/sebha_tab.dart';
import 'package:islamiapp1/home_screen/tab/time_tab/time_tab.dart';
import 'package:islamiapp1/utils/app_assets.dart';
import 'package:islamiapp1/utils/app_color.dart';

class HomeScreen extends StatefulWidget {
  static const String routName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // HomeScreen({super.key});
  int selectedIndex = 0;
  List<Widget> tabsList = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String> backgroundImages = [
    AppAssets.quranBg,
    AppAssets.hadethBg,
    AppAssets.sebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            backgroundImages[selectedIndex],
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(AppAssets.islami),
              Expanded(child: tabsList[selectedIndex]),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          selectedIndex = index;
          setState(() {});
        },
        items: [
          BuildBottomNavigationBarItem(
            icon: AppAssets.iconQuran,
            label: 'Quran',
            index: 0,
          ),
          BuildBottomNavigationBarItem(
            icon: AppAssets.iconHadeth,
            label: 'Hadeth',
            index: 1,
          ),
          BuildBottomNavigationBarItem(
            icon: AppAssets.iconSebha,
            label: 'Sebha',
            index: 2,
          ),
          BuildBottomNavigationBarItem(
            icon: AppAssets.iconRadio,
            label: 'Radio',
            index: 3,
          ),
          BuildBottomNavigationBarItem(
            icon: AppAssets.iconTime,
            label: 'Time',
            index: 4,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem BuildBottomNavigationBarItem({
    required String icon,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex == index
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(66),
                color: AppColor.grayColor,
              ),
              child: ImageIcon(AssetImage(icon)),
            )
          : ImageIcon(AssetImage(icon)),
      label: label,
    );
  }
}
