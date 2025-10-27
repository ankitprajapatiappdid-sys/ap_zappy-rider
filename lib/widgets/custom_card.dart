import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget CustomCard(Color color, String title, String distance) {

  return Container(
    width: 142,
    height: 110,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      gradient:  LinearGradient(
        colors: [color, color],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: Stack(
      children: [
        // Circular overlay shape
        Positioned(
          top: -20,
          right: -30,
          child: Container(
            width: 102,
            height: 102,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
          ),
        ),
        // Text content
        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: GoogleFonts.sourceSans3(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                distance,
                style: GoogleFonts.sourceSans3(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );;
}