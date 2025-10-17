class OnboardingPageData {
  final String imagePath;
  final String title;
  final String description;

  OnboardingPageData({
    required this.imagePath,
    required this.title,
    required this.description,
  });
}

List<OnboardingPageData> onboardingPages = [
  OnboardingPageData(
    imagePath: 'assets/OBJECTS.PNG',
    title: 'Accept Orders Easily',
    description: 'Get instant order notifications and accept deliveries with just one tap. Stay connected with nearby restaurants effortlessly.',
  ),
  OnboardingPageData(
    imagePath: 'assets/OBJECTS2.PNG',
    title: 'Fast & Reliable Deliveries',
    description: 'Navigate with accurate maps and deliver food on time. Happy customers mean more earnings for you',
  ),
  OnboardingPageData(
    imagePath: 'assets/OBJECTS3.PNG',
    title: 'Earn More, Grow More',
    description: 'Complete more deliveries, unlock incentives, and maximize your income while working on your own schedule.',
  ),
];