import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget {
  void Function(int)? onTabChange;
  MyBottomNavBar({super.key, required this.onTabChange});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric( horizontal: 10.0 , vertical: 10.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(80),
        ),
        child: GNav(
          color: Colors.white,
          activeColor: Colors.black,
          tabActiveBorder: Border.all(color: Colors.white),
          tabBackgroundColor: Colors.white,
          mainAxisAlignment: MainAxisAlignment.center,
          tabBorderRadius: 200,
          gap: 8,
          onTabChange: (value) => onTabChange!(value),
          tabs: [
            GButton(
              icon: Icons.home,
              text: 'Shop',
              textColor: Colors.black, // Text
              iconColor: Colors.white, // Icon
              
            ),
            GButton(
              icon: Icons.shopping_bag_rounded,
              text: 'card',
              textColor: Colors.black, // Text
              iconColor: Colors.white, // Icon
            ),
            GButton(
              icon: Icons.add_box_rounded,
              text: 'order',
              textColor: Colors.black, // Text
              iconColor: Colors.white, // Icon
            ),
            GButton(
              icon: Icons.account_circle,
              text: 'profile',
              textColor: Colors.black, // Text
              iconColor: Colors.white, // Icon
            ),
          ]
          ),
      ),
    );
  }
}