import '../core/gen/assets.gen.dart';

class OnboardingData {
  String img;
  String title;
  String? description;

  OnboardingData({
    required this.img,
    required this.title,
    this.description,
  });

  static List<OnboardingData> onboardingAllData = [
    OnboardingData(
      img: Assets.images.onboarding1.path,
      title: "Welcome To Islmi App",
    ),
    OnboardingData(
      img: Assets.images.onboarding2.path,
      title: "Welcome To Islami",
      description: "We Are Very Excited To Have You In Our Community",
    ),
    OnboardingData(
      img: Assets.images.onboarding3.path,
      title: "Reading the Quran",
      description: "Read, and your Lord is the Most Generous",
    ),
    OnboardingData(
      img: Assets.images.onboarding4.path,
      title: "Bearish",
      description: "Praise the name of your Lord, the Most High",
    ),
    OnboardingData(
      img: Assets.images.onboarding5.path,
      title: "Holy Quran Radio",
      description:
      "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
}
