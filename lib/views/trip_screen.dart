import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/navigation_controller.dart';
import '../controllers/trip_data_controller.dart';
import '../widgets/closed_trip_card.dart';
import '../widgets/trip_card.dart';

class TripScreen extends StatefulWidget {
  const TripScreen({super.key});

  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> {
  final TripDataController tripDataController=Get.find<TripDataController>();
  final NavigationController navController = Get.find<NavigationController>();
  int _selectedTripCard = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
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
        title: Text("Trips",style: GoogleFonts.sourceSans3(
          fontSize: 16.sp,
        ),),
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTripButton(0,"Total"),
              _buildTripButton(1,"Ongoing "),
              _buildTripButton(2,"Closed")
            ],
          ),
          SizedBox(height: 20,),
          tripDataController.tripData.isNotEmpty
              ?_selectedTripCard==2?ListView.builder(
              shrinkWrap: true,
              itemCount: tripDataController.tripData.length,
              itemBuilder: (context,index){
                final data=tripDataController.tripData[index];
                return closedTripCard(data);
              }
          ) :ListView.builder(
              shrinkWrap: true,
              itemCount: tripDataController.tripData.length,
              itemBuilder: (context,index){
                final data=tripDataController.tripData[index];
                return tripCard(data);
              }
          )
              :Padding(
            padding: const EdgeInsets.only(top:200),
            child: Center(
              child: Text('Tap "Create Trip" to begin',style: GoogleFonts.sourceSans3(
                  fontSize: 20,
                  fontStyle: FontStyle.italic,
                  color: Color(0xffBCBCBC)
              ),),
            ),
          )
        ],
      ),
    );
  }


  Widget _buildTripButton(int index, String title) {
    final bool isSelected = _selectedTripCard == index;
    final Color cardColor = isSelected ? Colors.yellow.shade600 : Colors.white;


    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTripCard = index;
        });
      },
      child: Container(
        width: 110.w,
        height: 39.h,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          color: cardColor,
          border:
            Border.all(
              width: 1,
              color: Color(0xffD3D3D3)
            )
          ,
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
          ],
        ),
      ),
    );
  }
}
