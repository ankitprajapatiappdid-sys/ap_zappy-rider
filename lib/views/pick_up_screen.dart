import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zappy_rider_demo/views/create_trip.dart';

import '../controllers/navigation_controller.dart';
import '../utils/colorScheme.dart';

class PickUpScreen extends StatefulWidget {
  const PickUpScreen({super.key});

  @override
  State<PickUpScreen> createState() => _PickUpScreenState();
}

class _PickUpScreenState extends State<PickUpScreen> {
  final AppColorScheme mColor= AppColorScheme();
  final NavigationController navController = Get.find<NavigationController>();

  final List<Map<String, String>> dashboardData = [
    {"Image": "assets/dashboardImg/menu1.jpg", "name": "Mehfil Cuisine"},
    {"Image": "assets/dashboardImg/menu2.jpg", "name": "Tandoori Tales"},
    {"Image": "assets/dashboardImg/menu3.jpg", "name": "Curry-e-Khaas"},
    {"Image": "assets/dashboardImg/menu4.jpg", "name": "Zaika Junction"},
    {"Image": "assets/dashboardImg/menu5.jpg", "name": "Masala-e-Magic"},
    {"Image": "assets/dashboardImg/menu6.jpg", "name": "Roti Rasoi"},
    {"Image": "assets/dashboardImg/menu1.jpg", "name": "Mehfil Cuisine"},
    {"Image": "assets/dashboardImg/menu2.jpg", "name": "Tandoori Tales"},
    {"Image": "assets/dashboardImg/menu3.jpg", "name": "Curry-e-Khaas"},
    {"Image": "assets/dashboardImg/menu4.jpg", "name": "Zaika Junction"},
    {"Image": "assets/dashboardImg/menu5.jpg", "name": "Masala-e-Magic"},
    {"Image": "assets/dashboardImg/menu6.jpg", "name": "Roti Rasoi"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Container(
              height: 45.h,
              width: 45.h,
              decoration: BoxDecoration(
                color: mColor.mainColor.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 20,
                  color: Colors.black54,
                ),
                onPressed: () {
                  navController.changeTabIndex(0);
                },

              ),
            ),
          ),
          title: Text("Pick-Up Points",style: GoogleFonts.sourceSans3(
            fontSize: 16.sp,
          ),),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
          child: Column(
            children: [
              GridView.builder(
                shrinkWrap: true,
                itemCount: dashboardData.length,
                physics: AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(vertical: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,

                ),
                itemBuilder: (context, index) {
                  final data = dashboardData[index];
                  return GestureDetector(
                    onTap: (){
                      Get.to(CreateTrip(pImg: "${data["Image"]}",pName: "${data["name"]}"));
                    },
                    child: Column(
                      children: [


                        ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          clipBehavior: Clip.hardEdge,

                          child: Image.asset(data["Image"]!,width: 100,height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 3.h,),
                        Text(
                          data["name"]!,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.sourceSans3(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
