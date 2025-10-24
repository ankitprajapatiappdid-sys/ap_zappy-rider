import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/onboardingData.dart';
import '../utils/colorScheme.dart';
import '../widgets/custom_button.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});


  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}


class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  final AppColorScheme mColor= AppColorScheme();
  int currentIndex = 0;

  void nextPage() {
    if (currentIndex < onboardingPages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
     Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));
    }
  }


  void prevPage() {
    if (currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 800),
      builder: (context, child) => Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [

            if(currentIndex ==0)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 380.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDD228).withOpacity(0.1),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(180.r),
                        topRight: Radius.circular(180.r),
                      ),
                    ),
                  ),
                ),
              ),
            if(currentIndex==1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    height: 520.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDD228).withOpacity(0.1),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(180.r),
                        bottomRight: Radius.circular(180.r),
                      ),
                    ),
                  ),
                ),
              ),


            if(currentIndex ==2)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 450.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDD228).withOpacity(0.1),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(180.r),
                        topRight: Radius.circular(180.r),
                      ),
                    ),
                  ),
                ),
              ),


            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Column(
                children: [

                  SizedBox(height: 50.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (currentIndex > 0)
                        Container(
                          height: 36.h,
                          width: 36.h,
                          decoration: BoxDecoration(
                            color: mColor.mainColor.withOpacity(0.4),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 16,
                              color: Colors.black87,
                            ),
                            onPressed: prevPage,
                          ),
                        )
                      else
                        SizedBox(width: 36.h),


                      if(currentIndex != 2)
                        GestureDetector(
                          onTap: () => Navigator.push((context),MaterialPageRoute(builder: (_) => LoginScreen(),)),
                          child: Text(
                            "Skip",
                            style: GoogleFonts.sourceSans3(
                              decoration: TextDecoration.underline,
                              decorationColor: mColor.mainColor,
                              color: mColor.mainColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                    ],
                  ),

                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: onboardingPages.length,
                      onPageChanged: (index) {
                        setState(() => currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        final data = onboardingPages[index];
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Text(
                              data.title,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.sourceSans3(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 12.h),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 28.w),
                              child: Text(
                                data.desc,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.sourceSans3(
                                  fontSize: 18.sp,
                                  color: Colors.grey[700],
                                  height: 1.5,
                                ),
                              ),
                            ),
                            SizedBox(height: 10.h),

                            Container(
                              width: 130.w,
                              height: 3.h,
                              color: Colors.amber[800],
                            ),

                            SizedBox(height: 50.h),

                            Image.asset(
                              data.image,
                              height: 260.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  customButton(currentIndex == onboardingPages.length - 1
                      ? "Let's Go"
                      : "Next",nextPage),
                  SizedBox(height: 16.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


