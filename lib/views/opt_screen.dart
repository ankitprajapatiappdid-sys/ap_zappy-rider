import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zappy_rider_demo/widgets/custom_button.dart';

import '../utils/colorScheme.dart';
import '../widgets/otp_widget.dart';
import 'dashboard.dart';
import 'main_home.dart';

class OtpScreen extends StatelessWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});


  @override
  Widget build(BuildContext context) {
    final AppColorScheme mColor= AppColorScheme();

    void nextPage(){
      Navigator.push(context, MaterialPageRoute(builder: (_)=> MainHome()));
    }
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: NeverScrollableScrollPhysics(),
          child: Column(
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
                      "We’ve sent an OTP to your phone number\n+91 $phoneNumber. Type it in to proceed.",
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
                        Text(
                          "Resend OTP",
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
          ),
        ),
      ),
    );
  }
}