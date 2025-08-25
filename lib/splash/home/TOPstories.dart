import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';

class HomeTop extends StatelessWidget {
  const HomeTop({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final profileRadius = screenWidth * 0.06;
    final iconSize = profileRadius; // Icon inside profile circle

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenHeight * 0.04,
      ),
      child: Row(
        children: [
          // Profile button
          CircleAvatar(
            radius: profileRadius,
            backgroundColor: AppColors.primary,
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: iconSize * 0.8,
            ),
          ),
          SizedBox(width: screenWidth * 0.04),

          // Search bar
          Expanded(
            child: Container(
              height: screenHeight * 0.045,
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    color: Colors.white70,
                    size: iconSize * 0.7,
                  ),
                  SizedBox(width: screenWidth * 0.02),
                  Text(
                    "Search",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.03),
          // Message icon
          CircleAvatar(
            radius: profileRadius * 0.9,
            backgroundColor: AppColors.primary,
            child: Icon(
              Icons.message,
              color: Colors.white,
              size: iconSize * 0.8,
            ),
          ),
        ],
      ),
    );
  }
}
