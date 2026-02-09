import 'package:flutter/material.dart';
import 'package:islami/widgets/radio_widget.dart';
import 'package:toggle_switch/toggle_switch.dart';
import '../core/gen/assets.gen.dart';

class RadioView extends StatefulWidget {
  const RadioView({super.key});

  @override
  State<RadioView> createState() => _RadioViewState();
}

class _RadioViewState extends State<RadioView> {
  bool showRadios = true;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: Assets.images.radioBackground.provider(),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Assets.images.imgHeader.image(),
                SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return ToggleSwitch(
                        minWidth: constraints.maxWidth / 2,
                        minHeight: 45,
                        cornerRadius: 20.0,
                        activeBgColors: const [
                          [Color(0xffE2BE7F)],
                          [Color(0xffE2BE7F)],
                        ],
                        activeFgColor: Color(0xff202020),
                        inactiveBgColor: Colors.black12,
                        inactiveFgColor: Colors.white,
                        initialLabelIndex: selectedIndex,
                        totalSwitches: 2,
                        labels: ['Radio', 'Reciters'],
                        customTextStyles: const [
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                        ],
                        radiusStyle: true,
                        onToggle: (index) {
                          setState(() {
                            selectedIndex = index!;
                            showRadios = selectedIndex == 0;
                          });
                        },
                      );
                    },
                  ),
                ),

                SizedBox(height: 18),
                if (showRadios) ...[
                  RadioWidget(
                    img: Assets.images.mosqueradio.image(),
                    text: "Radio Ibrahim Al-Akdar",
                  ),
                  SizedBox(height: 16),
                  RadioWidget(
                    img: Assets.images.soundwave.image(),
                    text: "Radio Al-Qaria Yassen",
                    icon1: Icons.pause,
                    icon2: Icons.volume_off_sharp,
                  ),
                  SizedBox(height: 16),
                  RadioWidget(
                    img: Assets.images.mosqueradio.image(),
                    text: "Radio Ahmed Al-trabulsi",
                  ),
                  SizedBox(height: 16),
                  RadioWidget(
                    img: Assets.images.mosqueradio.image(),
                    text: "Radio Addokali Mohammad Alalim",
                  ),
                ] else
                  ...[
                    RadioWidget(
                      img: Assets.images.mosqueradio.image(),
                      text: "Ibrahim Al-Akdar",
                    ),
                    SizedBox(height: 16),
                    RadioWidget(
                      img: Assets.images.soundwave.image(),
                      text: "Akram Alalaqmi",
                      icon1: Icons.pause,
                      icon2: Icons.volume_off_sharp,
                    ),
                  ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
