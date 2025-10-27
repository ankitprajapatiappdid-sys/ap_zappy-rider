import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sliding_action_button/sliding_action_button.dart';
import 'package:zappy_rider_demo/controllers/navigation_controller.dart';
import 'package:zappy_rider_demo/utils/colorScheme.dart';
import 'package:zappy_rider_demo/views/pick_up_screen.dart';

import '../controllers/trip_data_controller.dart';
import '../main.dart';
import 'create_trip.dart';



class Dashboard extends StatefulWidget {
  const Dashboard({super.key});


  @override
  State<Dashboard> createState() => _DashboardState();
}


class _DashboardState extends State<Dashboard> {
  final NavigationController navController=Get.find<NavigationController>();
  final AppColorScheme mColor = AppColorScheme();
  final TripDataController tripDataController=Get.put(TripDataController());

  bool punchIn = false;
  int _selectedTripCard = -1; // <-- Track selected card


  final List<Map<String, String>> dashboardData = [
    {"Image": "assets/dashboardImg/menu1.jpg", "name": "Mehfil Cuisine"},
    {"Image": "assets/dashboardImg/menu2.jpg", "name": "Tandoori Tales"},
    {"Image": "assets/dashboardImg/menu3.jpg", "name": "Curry-e-Khaas"},
    {"Image": "assets/dashboardImg/menu4.jpg", "name": "Zaika Junction"},
    {"Image": "assets/dashboardImg/menu5.jpg", "name": "Masala-e-Magic"},
    {"Image": "assets/dashboardImg/menu6.jpg", "name": "Roti Rasoi"},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Drawer Header'),
            ),
            ListTile(
              title: const Text('Item 1'),
              onTap: () {
              },
            ),
            ListTile(
              title: const Text('Item 2'),
              onTap: () {
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          scaffoldKey.currentState?.openDrawer();
        }, icon: Image.asset("assets/icons/hamburger.png")),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        flexibleSpace:  Container(
          height: 50.h,
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                mColor.mainColor.withOpacity(0.8),
                Colors.white.withOpacity(0.5)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),

      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // IconButton(
                    //   onPressed: () {
                    //     scaffoldKey.currentState?.openDrawer();
                    //   },
                    //   icon: Image.asset(
                    //     'assets/icons/hamburger.png',
                    //     width: 40.w,
                    //     height: 40.h,
                    //   ),
                    // ),
                    RichText(
                      text: TextSpan(
                        text: "Hello,",
                        style: GoogleFonts.sourceSans3(
                          fontWeight: FontWeight.bold,
                          fontSize: 25.sp,
                          color: mColor.mainColor,
                        ),
                        children: [
                          TextSpan(
                            text: " Rakesh",
                            style: GoogleFonts.sourceSans3(
                              fontWeight: FontWeight.bold,
                              fontSize: 25.sp,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      "Good morning",
                      style: GoogleFonts.sourceSans3(fontSize: 15.sp),
                    ),
                  ],
                ),
                Image.asset(
                  "assets/dashboard_day_card.png",
                  height: 80.h,
                ),
              ],
            ),
            SizedBox(height: 10.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTripCard(0, "Total Trips", "10"),
                SizedBox(width: 10,),
                _buildTripCard(1, "Ongoing Trips", "02"),
                SizedBox(width: 10,),
                _buildTripCard(2, "Closed Trips", "08"),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              height: 68.h,
              width: 378.w,
              // margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [mColor.lightGray, mColor.darkGray],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 47.h,
                      width: 47.w,
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.7),
                        borderRadius:
                        const BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Image.asset('assets/icons/map.png'),
                    ),
                    SizedBox(width: 15.w),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total Travel Distance",
                            style: GoogleFonts.sourceSans3(
                                color: Colors.white60, fontSize: 16.sp)),
                        Text("18.4 Km",
                            style: GoogleFonts.sourceSans3(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.sp))
                      ],
                    ),
                    const Spacer(),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Pick-Up Points",
                  style: GoogleFonts.sourceSans3(
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    navController.changeTabIndex(1);
                  },
                  child: Text(
                    "View More",
                    style: GoogleFonts.sourceSans3(
                      decoration: TextDecoration.underline,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff737272),
                    ),
                  ),
                ),
              ],
            ),
            GridView.builder(
              shrinkWrap: true,
              itemCount: dashboardData.length,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.8,
                mainAxisExtent: 140
              ),
              itemBuilder: (context, index) {
                final data = dashboardData[index];
                return GestureDetector(
                  onTap: (){
                    Get.to(CreateTrip(pImg: "${data["Image"]}",pName: "${data["name"]}"));
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[200],
                          image: DecorationImage(
                              image: AssetImage(data["Image"]!),
                              fit: BoxFit.cover),
                          boxShadow: [
                            BoxShadow(
                                offset: const Offset(0.5, 0.5),
                                color: Colors.grey.shade100,
                                spreadRadius: 3)
                          ],
                        ),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        data["name"]!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.sourceSans3(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Obx(()=> CircleSlideToActionButton(
              width: 360,
              parentBoxRadiusValue: 27,
              circleSlidingButtonSize: 47,
              leftEdgeSpacing: 10,
              rightEdgeSpacing: 10,
              initialSlidingActionLabel: navController.punchIn.value ? 'Slide to Punch Out':'Slide to Punch In',
              finalSlidingActionLabel: 'Slide to Punch Out',

              circleSlidingButtonIcon: Icon(
                Icons.arrow_forward_ios,
                color: navController.punchIn.value ? Colors.red: Colors.green,
              ),
              parentBoxBackgroundColor:navController.punchIn.value ? Colors.red: Colors.green,
              parentBoxDisableBackgroundColor: Colors.grey,
              circleSlidingButtonBackgroundColor: Colors.white,
              isEnable: true,
              onSlideActionCompleted: () {
                navController.punchIn.value=!navController.punchIn.value;
              },
              onSlideActionCanceled: () {
                navController.punchIn.value=!navController.punchIn.value;
              },
            )),
            SizedBox(height: 20.h,)
          ],
        ),
      ),

    );
  }

  Widget _buildTripCard(int index, String title, String count) {
    final bool isSelected = _selectedTripCard == index;
    final Color cardColor = isSelected ? Colors.yellow.shade600 : Colors.white;


    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTripCard = index;
        });
      },
      child: Container(
        width: 100.w,
        height: 89.h,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          color: cardColor,
          boxShadow: const [
            BoxShadow(
              offset: Offset(2, 2),
              color: Colors.black12,
              blurRadius: 3,
              spreadRadius: 1,
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: GoogleFonts.sourceSans3(
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              count,
              style: GoogleFonts.sourceSans3(
                fontSize: 25.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

