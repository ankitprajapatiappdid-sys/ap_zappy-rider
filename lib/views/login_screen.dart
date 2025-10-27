import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zappy_rider_demo/widgets/custom_button.dart';
import '../utils/colorScheme.dart';
import 'opt_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});


  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final AppColorScheme mColor= AppColorScheme();


  void nextPage(){
    if(_phoneController.text.length ==10){
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OtpScreen(
            phoneNumber: _phoneController.text,
          ),
        ),
      );
    }else{
      Get.snackbar("Mobile Number", "Please enter correct mobile number");
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: ClampingScrollPhysics(),
        child: Column(
          children: [
            Image.asset(
              'assets/login.png', // replace with your asset
              fit: BoxFit.cover,
              width: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SizedBox(height: 20.h),
                  Text(
                    "Welcome",
                    style: GoogleFonts.sourceSans3(
                      fontSize: 40.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Enter Your Mobile Number to Get Started with ",
                    style: GoogleFonts.sourceSans3(color: Colors.black54,fontSize: 16.sp),
                  ),
                  Text(
                    "Zappy Rider App",
                    style: GoogleFonts.sourceSans3(
                        color: mColor.mainColor, fontWeight: FontWeight.w600,fontSize: 16.sp),
                  ),

                  SizedBox(height: 25.h),
                  TextField(
                    maxLength: 10,
                    style: GoogleFonts.sourceSans3(color: Colors.black, fontSize: 16.sp),
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: InputDecoration(

                      labelText: "Mobile Number",
                      labelStyle: GoogleFonts.sourceSans3(color: mColor.mainColor, fontSize: 16.sp),
                      hintText: "Enter mobile number",
                      hintStyle: GoogleFonts.sourceSans3(color: Colors.black54, fontSize: 16.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  customButton(
                      "Send OTP",
                      nextPage
                  ),

                  SizedBox(height: 100.h,),
                  RichText(
                    textAlign: TextAlign.center,
                      text: TextSpan(
                    text: "By providing my phone number, I hereby consent to and acknowledge the ",
                      style: GoogleFonts.sourceSans3(
                        fontSize: 11.sp,
                        color: Colors.black54,
                      ),
                    children: [
                      TextSpan(
                        text:"Terms & Conditions ",
                          style: GoogleFonts.sourceSans3(
                            fontSize: 11.sp,
                            color: mColor.mainColor,
                          )
                      ),
                      TextSpan(
                          text:"and ",
                          style: GoogleFonts.sourceSans3(
                            fontSize: 11.sp,
                            color: Colors.black54,
                          )
                      ),
                      TextSpan(
                          text:"Privacy Policy ",
                          style: GoogleFonts.sourceSans3(
                            fontSize: 11.sp,
                            color: mColor.mainColor,
                          )
                      ),
                      TextSpan(
                          text:"governing the use of the Mobile App",
                          style: GoogleFonts.sourceSans3(
                            fontSize: 11.sp,
                            color: Colors.black54,
                          )
                      ),
                    ]
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

