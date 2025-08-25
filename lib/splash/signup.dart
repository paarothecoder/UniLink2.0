import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/app_color.dart';

class SignUpPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final Color brandColor = AppColors.primary;

  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final horizontalPadding = screenWidth * 0.07;
    final logoHeight = screenHeight * 0.1;
    final containerWidth = screenWidth * 0.85;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            children: [
              // Logo + App Name + Tagline
              Column(
                children: [
                  Image.asset('assets/pic/circle_logo.png', height: logoHeight),
                  SizedBox(height: screenHeight * 0.01),
                  Text(
                    "UniLink",
                    style: GoogleFonts.quicksand(
                      fontSize: screenWidth * 0.08,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "Linking Togetherness",
                    style: GoogleFonts.quicksand(
                      fontSize: screenWidth * 0.035,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.05),

              // Curved Sign-Up Card
              Container(
                width: containerWidth,
                padding: EdgeInsets.all(screenWidth * 0.05),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _buildTextField(
                      label: "Email",
                      icon: Icons.email,
                      controller: emailController,
                      screenWidth: screenWidth,
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    _buildTextField(
                      label: "Username",
                      icon: Icons.person,
                      controller: usernameController,
                      screenWidth: screenWidth,
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    _buildTextField(
                      label: "Password",
                      icon: Icons.lock,
                      controller: passwordController,
                      screenWidth: screenWidth,
                      isPassword: true,
                    ),
                    SizedBox(height: screenHeight * 0.025),
                    _buildTextField(
                      label: "Confirm Password",
                      icon: Icons.lock_outline,
                      controller: confirmPasswordController,
                      screenWidth: screenWidth,
                      isPassword: true,
                    ),
                    SizedBox(height: screenHeight * 0.03),

                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brandColor,
                          padding: EdgeInsets.symmetric(
                            vertical: screenHeight * 0.02,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Sign Up",
                          style: TextStyle(fontSize: screenWidth * 0.045),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Back to Login
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Already have an account?",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: brandColor,
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    required double screenWidth,
    bool isPassword = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: TextStyle(color: Colors.white, fontSize: screenWidth * 0.04),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: brandColor),
        labelStyle: TextStyle(color: brandColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: brandColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: brandColor, width: 2),
        ),
      ),
    );
  }
}
