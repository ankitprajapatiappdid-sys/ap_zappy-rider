import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zappy_rider_demo/controllers/navigation_controller.dart';
import 'package:zappy_rider_demo/views/dashboard.dart';
import 'package:zappy_rider_demo/views/pick_up_screen.dart';
import 'package:zappy_rider_demo/views/report_screen.dart';
import 'package:zappy_rider_demo/views/trip_screen.dart';
import 'package:zappy_rider_demo/widgets/custom_bottom_navbar.dart';

class MainHome extends StatelessWidget {
  MainHome({super.key});

  final NavigationController navController = Get.put(NavigationController());

  final List<Widget> pages = [
    const Dashboard(),
    const PickUpScreen(),
    const TripScreen(),
    const ReportScreen(),
  ];



  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: pages[navController.currentIndex.value],
        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: navController.currentIndex.value,
          onTap: navController.changeTabIndex,
        ),
      );
    });
  }
}
