import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../controllers/navigation_controller.dart';
import '../utils/colorScheme.dart';
import '../widgets/Select_date_widget.dart';
import '../widgets/custom_card.dart';
import '../widgets/total_distance_card.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final AppColorScheme mColor= AppColorScheme();
  final NavigationController navController = Get.find<NavigationController>();
  String formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now());
  bool present=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        title: Text("Reports",style: GoogleFonts.sourceSans3(
          fontSize: 16.sp,
        ),),
      ),
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: (){
                    showDialog(context: context,
                        builder: (BuildContext context){
                          return  SelectDateWidget();
                        });

                  },
                  child: Container(
                    height: 40,
                    width: 148,
                    decoration: BoxDecoration(
                      color: Color(0xff2563EB),
                      borderRadius: BorderRadius.all(Radius.circular(10))
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Select Dates",style: GoogleFonts.sourceSans3(
                            fontSize: 15,
                            color: Colors.white
                          ),),
                          SizedBox(width: 10,),
                          Icon(Icons.keyboard_arrow_down,size: 30,color: Colors.white,)
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20,)
              ],
            ),
            Divider(),
            present?Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CustomCard(Color(0xffFFCC00),"Total Trips","10"),
                    CustomCard(Color(0xff645EC3),"Total Distance","10 Km"),
                  ],
                ),
                SizedBox(height: 10,),
                ListView.builder(
                  physics: AlwaysScrollableScrollPhysics(),
                  shrinkWrap: true,
                    itemCount: 15,
                    itemBuilder: (context,index){
                      return ListTile(
                        title: Text("Trip Id #123$index",style: GoogleFonts.sourceSans3(
                          color: Colors.black,
                          fontSize: 18
                        ),),
                        subtitle: Text(formattedDate),
                      );
                    }
                ),
              ],
            ) : Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text("Select dates to check your \n trip distance records",style: GoogleFonts.sourceSans3(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: Color(0xffB5B5B5),
                  ),textAlign: TextAlign.center,),

                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
