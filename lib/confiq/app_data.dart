import 'package:groomglam/confiq/app_assets.dart';

class OnboardingItem {
  final String image;
  final String title;
  final String description;

  OnboardingItem({
    required this.image,
    required this.title,
    required this.description,
  });
}

class OnboardingData {
  final List<OnboardingItem> items = [
    OnboardingItem(
      image: AppAssets.onboarding1,
      title: 'Book Appointments',
      description:
          'Easily schedule your salon and grooming services in just a few taps.',
    ),
    OnboardingItem(
      image: AppAssets.onboarding2,
      title: 'Expert Stylists',
      description:
          'Get styled by top professionals with years of trusted experience.',
    ),
    OnboardingItem(
      image: AppAssets.onboarding3,
      title: 'Easy Payments',
      description:
          'Pay securely with multiple options and enjoy a hassle-free experience.',
    ),
    OnboardingItem(
      image: AppAssets.onboarding4,
      title: 'Select Your Language',
      description:
          'Choose your preferred language to personalize your experience.',
    ),
  ];
}
