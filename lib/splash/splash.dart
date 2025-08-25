import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/splash/loginscreen.dart'; // Your login page

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => UnilinkApp()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Responsive sizes
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final logoHeight = screenHeight * 0.15;
    final titleFontSize = screenWidth * 0.09;
    final taglineFontSize = screenWidth * 0.045;

    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Dark theme
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Image.asset('assets/pic/circle_logo.png', height: logoHeight),
            SizedBox(height: screenHeight * 0.03),

            // App Name
            Text(
              "Uni-Link",
              style: GoogleFonts.quicksand(
                fontSize: titleFontSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: screenHeight * 0.01),

            // Tagline / Motto
            Text(
              "Linking Togetherness",
              style: GoogleFonts.quicksand(
                fontSize: taglineFontSize,
                color: Colors.white70,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
