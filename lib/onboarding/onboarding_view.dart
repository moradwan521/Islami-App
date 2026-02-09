import 'package:flutter/material.dart';
import 'package:islami/layout/layout.dart';
import 'package:islami/onboarding/onboarding_data.dart';
import 'package:islami/widgets/indicator_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/gen/assets.gen.dart';
import '../widgets/onboarding_widget.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  PageController controller = PageController();
  int currentIndex = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.addListener(() {
      currentIndex = controller.page?.toInt() ?? 0;
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Assets.images.imgHeader.image(),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: OnboardingData.onboardingAllData.length,
                itemBuilder: (context, index) =>
                    OnboardingWidget(
                      onboardingData: OnboardingData.onboardingAllData[index],
                    ),
              ),
            ),
            Stack(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.animateToPage(
                          currentIndex - 1,
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: currentIndex == 0
                          ? SizedBox.shrink()
                          : Text(
                        "Back",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if (currentIndex == 4) {
                          _fun();
                        }
                        controller.animateToPage(
                          currentIndex + 1,
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text(
                        currentIndex == 4 ? "Finish" : "Next",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xffE2BE7F),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    OnboardingData.onboardingAllData.length,
                        (index) =>
                        IndicatorWidget(active: index == currentIndex),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _fun() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setBool('firstTime', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Layout()),
    );
  }
}
