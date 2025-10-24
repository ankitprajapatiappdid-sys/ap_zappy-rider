import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class CustomBottomNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;


  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });


  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}


class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: widget.currentIndex,
      onTap: widget.onTap,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle:  GoogleFonts.sourceSans3(fontWeight: FontWeight.bold),
      unselectedLabelStyle: GoogleFonts.sourceSans3(color: Colors.grey),
      showUnselectedLabels: true,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      items: [
        BottomNavigationBarItem(

          icon: Image.asset(
            'assets/icons/home.png',
            height: 24,
            width: 24,
              color: Colors.grey
          ),
          activeIcon: Image.asset(
            'assets/icons/home.png',
            height: 28,
            width: 28,
            color: Colors.blue,
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/icons/pick_up.png',
            height: 24,
            width: 24,
              color: Colors.grey
          ),
          activeIcon: Image.asset(
            'assets/icons/pick_up.png',
            height: 28,
            width: 28,
            color: Colors.blue,
          ),
          label: 'Pick-up Points',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/icons/trip.png',
            height: 24,
            width: 24,
              color: Colors.grey
          ),
          activeIcon: Image.asset(
            'assets/icons/trip.png',
            height: 28,
            width: 28,
            color: Colors.blue,
          ),
          label: 'Trips',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(
            'assets/icons/report.png',
            height: 24,
            width: 24,
            color: Colors.grey,
          ),
          activeIcon: Image.asset(
            'assets/icons/report.png',
            height: 28,
            width: 28,
            color: Colors.blue,
          ),
          label: 'Reports',
        ),
      ],
    );
  }
}

