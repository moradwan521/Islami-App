import 'dart:math';

import 'package:flutter/material.dart';
import '../core/gen/assets.gen.dart';

class SebhaView extends StatefulWidget {
  const SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView> {
  List<String> sebha = ["سبحان الله", "الحمد لله", "الله أكبر",];
  int counter = 0;
  late String titel = sebha[0];
  double t = 0.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: Assets.images.sebhaBackground.provider(),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Assets.images.imgHeader.image(),
            SizedBox(height: 16),
            Center(
              child: Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
                style: TextStyle(
                  color: Color(0xffFFFFFF),
                  fontWeight: FontWeight.w700,
                  fontSize: 36,
                ),
              ),
            ),
            SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                AnimatedRotation(
                    turns: t,
                    duration: Duration(milliseconds: 500),
                    child: InkWell(
                      onTap: () {
                        _onTap();
                      },
                      child: Assets.images.sebha.image(),)),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    Text(
                      titel,
                      style: TextStyle(
                        color: Color(0xffFFFFFF),
                        fontWeight: FontWeight.w700,
                        fontSize: 36,
                      ),
                    ),
                    Text(
                      counter.toString(),
                      style: TextStyle(
                        color: Color(0xffFFFFFF),
                        fontWeight: FontWeight.w700,
                        fontSize: 36,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _onTap() {
    counter++;
    t = t + (pi / 33);
    if (counter == 34) {
      titel = sebha[(sebha.indexOf(titel) + 1) % sebha.length];
      counter = 0;
    }
    setState(() {});
  }
}
