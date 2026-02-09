import 'package:flutter/cupertino.dart';
import 'package:islami/onboarding/onboarding_data.dart';

class OnboardingWidget extends StatelessWidget {
  const OnboardingWidget({super.key, required this.onboardingData,});

  final OnboardingData onboardingData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Image.asset(onboardingData.img),
          SizedBox(height: 30),

          Text(
            onboardingData.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Color(0xffE2BE7F),
            ),
          ),

          SizedBox(height: 30),

          if (onboardingData.description != null)
            Text(
              onboardingData.description!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xffE2BE7F),
              ),
            ),
          SizedBox(height: 30),

        ],
      ),
    );
  }
}
