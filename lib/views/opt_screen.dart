import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zappy_rider_demo/widgets/custom_button.dart';

import '../controllers/navigation_controller.dart';
import '../utils/colorScheme.dart';
import '../widgets/otp_widget.dart';
import 'main_home.dart';

class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final NavigationController navController = Get.put(NavigationController());
  final AppColorScheme mColor= AppColorScheme();


  void nextPage(){
    Navigator.push(context, MaterialPageRoute(builder: (_)=> MainHome()));
  }



  @override
  void initState() {
    super.initState();
    navController.startTimer();
  }

  @override
  Widget build(BuildContext context) {



    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Obx((){
            return
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 10.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed:(){
                      Navigator.pop(context);
                    }, icon: Icon(Icons.arrow_back_ios_new_rounded)),
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          height: 15.h,
                          width: 101.w,
                          decoration: BoxDecoration(
                              color: mColor.mainColor,
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(10),
                                  topLeft: Radius.circular(10)
                              )
                          ),
                        ),
                        SizedBox(height: 10.h,),
                        Container(
                          height: 15.h,
                          width: 198.w,
                          decoration: BoxDecoration(
                              color: mColor.mainColor,
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(10),
                                  topLeft: Radius.circular(10)
                              )
                          ),
                        ),
                        SizedBox(height: 10.h,),
                        Container(
                          height: 15.h,
                          width: 165.w,
                          decoration: BoxDecoration(
                              color: mColor.mainColor,
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(10),
                                  topLeft: Radius.circular(10)
                              )
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 100.h,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Text(
                        "Almost There!",
                        style: GoogleFonts.sourceSans3(
                          fontSize: 32.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        "We’ve sent an OTP to your phone number\n+91 ${widget.phoneNumber}. Type it in to proceed.",
                        style: GoogleFonts.sourceSans3(color: Colors.black54, fontSize: 14.sp,fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 30),
                      OtpInputWidget(otpLength: 4),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:  [
                          Text("Didn't receive it? ",style: GoogleFonts.sourceSans3(
                              fontSize: 15.sp
                          ),),
                          navController.canResend.value?GestureDetector(
                            onTap: (){
                              navController.startTimer();
                            },
                            child: Text(
                              "Resend OTP",
                              style: GoogleFonts.sourceSans3(
                                  fontSize: 15.sp,
                                  color: mColor.mainColor
                              ),
                            ),
                          ): Text(
                            navController.start.value.toString(),
                            style: GoogleFonts.sourceSans3(
                                fontSize: 15.sp,
                                color: mColor.mainColor
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30.h,),
                      customButton("Verify", nextPage),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),



              ],
            );
          }

          ),
        ),
      ),
    );
  }
}