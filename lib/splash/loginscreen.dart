import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/app_color.dart';
import 'package:myapp/splash/bottombar.dart';
import 'package:myapp/splash/signup.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(UnilinkApp());
}

class UnilinkApp extends StatelessWidget {
  const UnilinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniLink',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF121212),
        textTheme: GoogleFonts.quicksandTextTheme(ThemeData.dark().textTheme),
        primaryColor: AppColors.primary,
      ),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final Color brandColor = AppColors.primary;

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Screen dimensions for responsiveness
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Adjust padding and sizes based on screen size
    final horizontalPadding = screenWidth * 0.07;
    final logoHeight = screenHeight * 0.1;
    final containerWidth = screenWidth * 0.85;
    final storage = FlutterSecureStorage();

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

              // Curvy Login Card
              Container(
                width: containerWidth,
                padding: EdgeInsets.all(screenWidth * 0.05),
                decoration: BoxDecoration(
                  color: Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    // Email Field
                    _buildTextField(
                      controller: emailController,
                      label: 'Email',
                      icon: Icons.email,
                      brandColor: brandColor,
                      screenWidth: screenWidth,
                    ),
                    SizedBox(height: screenHeight * 0.025),

                    // Password Field
                    _buildTextField(
                      controller: passwordController,
                      label: 'Password',
                      icon: Icons.lock,
                      brandColor: brandColor,
                      screenWidth: screenWidth,
                      isPassword: true,
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    // Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(color: brandColor),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.015),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          final email = emailController.text.trim();
                          final password = passwordController.text.trim();

                          if (email.isEmpty || password.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Email and password are required",
                                ),
                              ),
                            );
                            return;
                          }

                          final url = Uri.parse("http://10.0.2.2:8000/login");

                          try {
                            final response = await http.post(
                              url,
                              headers: {"Content-Type": "application/json"},
                              body: jsonEncode({
                                "email": email,
                                "password": password,
                              }),
                            );

                            if (response.statusCode == 200) {
                              final data = jsonDecode(response.body);

                              // Save token securely
                              await storage.write(
                                key: "token",
                                value: data["token"],
                              );

                              // Navigate to HomeScreen
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BottomBarScreen(),
                                ),
                              );
                            } else {
                              final error = jsonDecode(response.body)["detail"];
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Login failed: $error")),
                              );
                            }
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error: $e")),
                            );
                          }
                        },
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
                          "Login",
                          style: TextStyle(fontSize: screenWidth * 0.045),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),

                    // Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: screenWidth * 0.035,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignUpPage(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign Up",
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
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required Color brandColor,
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
