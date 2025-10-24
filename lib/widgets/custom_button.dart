import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

Widget customButton(String name,VoidCallback onTap){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 50.h,
      width: 345.w,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.all(
          Radius.circular(5)
        )
      ),
      child: Stack(
        children: [
          Center(child: Text(name,style: GoogleFonts.sourceSans3(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white
          ),)),
          Container(
            height: 50.h,
            width: 185.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topRight: Radius.elliptical(150,90)
              ),
              gradient: LinearGradient(
                  colors: [Colors.transparent,Colors.white54],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight
              )
            ),
          ),

        ],
      ),
    ),
  );
}