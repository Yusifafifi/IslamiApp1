import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islamiapp1/model/time_prayer.dart';
import 'package:islamiapp1/utils/app_assets.dart' show AppAssets;
import 'package:islamiapp1/utils/app_color.dart' show AppColor;
import 'package:islamiapp1/utils/styleapp.dart';
import 'package:islamiapp1/utils/widget/time_azkar.dart';
import 'package:islamiapp1/utils/widget/time_widget.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery
        .of(context)
        .size
        .height;
    double width = MediaQuery
        .of(context)
        .size
        .width;
    List<TimePrayer> timesPrayer = [
      TimePrayer(name: 'Fajr', time: '04:24', pmOrAm: 'Am'),
      TimePrayer(name: 'Dhuhr', time: '01:04', pmOrAm: 'Am'),
      TimePrayer(name: 'Asr', time: '04:40', pmOrAm: 'pm'),
      TimePrayer(name: 'Maghrib', time: '07:59', pmOrAm: 'pm'),
      TimePrayer(name: 'Isha', time: '09:30', pmOrAm: 'pm'),
    ];
    return Scaffold(
      backgroundColor: AppColor.transparent,
      body: Column(
        spacing: height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(AppAssets.bg2time, width: double.infinity),
              Image.asset(AppAssets.bgTime1, width: double.infinity),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        TimeWidget(
                          text: '16 jul,',
                          date: '2024',
                          style: AppStyle.bold20Withe,
                          isStar: true,
                        ),
                        Column(
                          children: [
                            Text('Pray Time', style: AppStyle.bold24Gold2),
                            Text('Tuesday', style: AppStyle.bold24Black),
                          ],
                        ),
                        TimeWidget(
                          text: '09 Muh,',
                          date: '1446',
                          style: AppStyle.bold20Withe,
                        ),
                      ],
                    ),
                  ),
                  CarouselSlider.builder(
                    options: CarouselOptions(
                      height: 150,
                      viewportFraction: 0.35,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: true,
                    ),
                    itemCount: timesPrayer.length,
                    itemBuilder: (context, index, realIndex) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          vertical: height * 0.02,
                          horizontal: width * 0.08,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColor.blackColor, AppColor.goldColor2],
                            begin: AlignmentGeometry.topLeft,
                            end: AlignmentGeometry.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(timesPrayer[index].name,
                                  style: AppStyle.bold20Withe),
                              Text(timesPrayer[index].time,
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: AppColor.witheColor,
                                ),
                              ),
                              Text(timesPrayer[index].pmOrAm,
                                  style: AppStyle.bold20Withe),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Next Pray - '),
                        Text('02:22 '),
                        IconButton(onPressed: () {},
                            icon: Image.asset(AppAssets.volume))
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          Text('    Azkar', style: AppStyle.bold20Withe),
          Row(
            spacing: width * 0.03,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TimeAzkar(text: 'Evening Azkar', image: AppAssets.azkar),
              TimeAzkar(text: 'Morning Azkar', image: AppAssets.azkarNi),

            ],
          )
        ],
      ),
    );
  }
}
