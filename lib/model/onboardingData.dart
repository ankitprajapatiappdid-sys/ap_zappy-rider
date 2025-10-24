class OnboardingPageData {
  final String image;
  final String title;
  final String desc;

  OnboardingPageData({
    required this.image,
    required this.title,
    required this.desc,
  });
}

List<OnboardingPageData> onboardingPages = [
  OnboardingPageData(
    image: 'assets/onboarding1.png',
    title: 'Accept Orders Easily',
    desc: 'Get instant order notifications and accept deliveries with just one tap.\n Stay connected with nearby restaurants effortlessly.',
  ),
  OnboardingPageData(
    image: 'assets/onboarding2.png',
    title: 'Fast & Reliable Deliveries',
    desc: 'Navigate with accurate maps \nand deliver food on time.\n Happy customers mean more \nearnings for you.',
  ),
  OnboardingPageData(
    image: 'assets/onboarding3.png',
    title: 'Earn More, Grow More',
    desc: 'Complete more deliveries, unlock incentives, and maximize your\n income while working on your own schedule.',
  ),
];