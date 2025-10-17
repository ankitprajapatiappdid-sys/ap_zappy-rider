import 'package:flutter/material.dart';

import '../utils/colorScheme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {

  final AppColorScheme appColorScheme=AppColorScheme();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(onPressed: (){},
              child: Text(
                "Skip",
                style: TextStyle(color: appColorScheme.mainColor),
              )
          )
        ],
      ),
      body: Column(
        children: [
          Text("")
        ],
      ),
    );
  }
}
