import 'package:flutter/material.dart';
import 'package:islami/hadith/hadith_view.dart';
import 'package:islami/quran/quran_view.dart';
import 'package:islami/radio/radio_view.dart';
import 'package:islami/sebha/sebha_view.dart';
import 'package:islami/time/time_view.dart';
import '../core/gen/assets.gen.dart';

class Layout extends StatefulWidget {
  const Layout({super.key});

  @override
  State<Layout> createState() => _LayoutState();
}

int selectedBottonBarIndex = 0;

List<Widget> screens = [
  QuranView(),
  HadithView(),
  SebhaView(),
  RadioView(),
  TimeView(),
];

class _LayoutState extends State<Layout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedBottonBarIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedBottonBarIndex,
        onTap: (int index) {
          selectedBottonBarIndex = index;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Assets.icons.quranBlack.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.quranWhite.svg(),
            ),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.hadethBlack.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.hadethWhite.svg(width: 25, height: 25),
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.sebhaBlack.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.sebhaWhite.svg(width: 25, height: 25),
            ),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.radioBlack.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.radioWhite.svg(width: 25, height: 25),
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: Assets.icons.timeBlack.svg(width: 25, height: 25),
            activeIcon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Assets.icons.timeWhite.svg(width: 25, height: 25),
            ),
            label: "Time",
          ),
        ],

        backgroundColor: Color(0xffE2BE7F),
      ),
    );
  }
}
