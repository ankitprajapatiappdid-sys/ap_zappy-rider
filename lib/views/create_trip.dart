import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/trip_data_controller.dart';
import '../widgets/trip_card.dart';
import 'create_form.dart';

class CreateTrip extends StatefulWidget {
  String pImg;
  String pName;
  CreateTrip({required this.pImg,required this.pName,super.key});

  @override
  State<CreateTrip> createState() => _CreateTripState();
}

class _CreateTripState extends State<CreateTrip> {

  final TripDataController tripDataController=Get.find<TripDataController>();
  
  @override
  Widget build(BuildContext context) {
    log(tripDataController.tId.toString(),name: "Trip Data");
    return Scaffold(
      body: SingleChildScrollView(
        child:
           Obx((){
             return Column(
               children: [
                 Stack(
                   clipBehavior: Clip.none,
                   children: [
                     ClipRRect(
                       borderRadius: BorderRadius.only(
                           bottomLeft: Radius.circular(50),
                           bottomRight: Radius.circular(50)
                       ),
                       child: SizedBox(
                         width: double.infinity,
                         height: 248.h,// Set the desired height
                         child: Image.asset(widget.pImg, fit: BoxFit.cover),
                       ),
                     ),
                     Positioned(
                       top: 200,
                       right: 0,
                       left: 250,
                       child: Image.asset("assets/icons/call.png",height: 50,width: 50,)
                     ),
                     Positioned(
                       top: 230,
                       right: 120,
                       child: Container(
                         height: 67.h,
                         width: 210.w,
                         decoration: BoxDecoration(
                             color: Colors.white,
                             borderRadius: BorderRadius.all(
                                 Radius.circular(5)
                             )
                         ),
                         child: Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: Container(
                             height: 59.h,
                             width: 200.w,
                             decoration: BoxDecoration(
                                 color: Colors.yellow,
                                 borderRadius: BorderRadius.all(
                                     Radius.circular(5)
                                 )
                             ),
                             child: Column(
                               mainAxisAlignment: MainAxisAlignment.center,
                               crossAxisAlignment: CrossAxisAlignment.center,
                               children: [
                                 Text(widget.pName,style: GoogleFonts.sourceSans3(
                                     fontSize: 25,
                                     fontWeight: FontWeight.bold,
                                     color: Colors.white
                                 ),),
                                 Padding(
                                   padding: const EdgeInsets.only(left: 25.0),
                                   child: Row(
                                     mainAxisAlignment: MainAxisAlignment.start,
                                     children: [
                                       Icon(Icons.location_on,size: 15,),
                                       Text("Wagale Estate, Thane",style: GoogleFonts.sourceSans3(
                                           fontSize: 10
                                       ),)
                                     ],
                                   ),
                                 )
                               ],
                             ),
                           ),
                         ),
                       ),
                     )

                   ],
                 ),
                 tripDataController.tripData.isNotEmpty
                     ?ListView.builder(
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
             );
           }

           ),
        ),

      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: (){
                Get.to(CreateForm());
              },
              child: Center(
                child: Container(
                  height: 73.h,
                  width: 229.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.all(
                            Radius.circular(10),
                          ),
                        boxShadow: [BoxShadow(
                          offset: Offset(2, 2),
                          color: Colors.black12
                        )]
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add,size: 24,color: Colors.white,),
                          SizedBox(width: 10.w,),
                          Text("Create Trip",style: GoogleFonts.sourceSans3(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                          ),)
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
