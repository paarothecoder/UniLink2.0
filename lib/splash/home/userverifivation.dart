import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';
import 'package:myapp/splash/signup.dart';

class UserVerificationPage extends StatefulWidget {
  const UserVerificationPage({super.key});

  @override
  State<UserVerificationPage> createState() => _UserVerificationPageState();
}

class _UserVerificationPageState extends State<UserVerificationPage> {
  String? selectedRole;
  final List<String> roles = ["Student", "Faculty", "Freshie", "Other"];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Container(
                height: isMobile ? 100 : 140,
                margin: const EdgeInsets.only(bottom: 24),
                child: Image.asset(
                  'assets/pic/circle_logo.png',
                  fit: BoxFit.contain,
                ),
              ),

              Text(
                "Who are you?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: isMobile ? 26 : 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              // Role options
              ...roles.map(
                (role) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRole = role;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 18,
                      ),
                      decoration: BoxDecoration(
                        color: selectedRole == role
                            ? AppColors.primary.withOpacity(0.15)
                            : Colors.white10,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: selectedRole == role
                              ? AppColors.primary
                              : Colors.white24,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            selectedRole == role
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: selectedRole == role
                                ? AppColors.primary
                                : Colors.white70,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            role,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Continue Button
              GestureDetector(
                onTap: selectedRole == null
                    ? null
                    : () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SignUpPage()),
                        );
                      },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: const EdgeInsets.symmetric(
                    vertical: 18,
                    horizontal: 36,
                  ),
                  decoration: BoxDecoration(
                    color: selectedRole == null
                        ? Colors.grey[800]
                        : AppColors.primary,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: selectedRole != null
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 6),
                            ),
                          ]
                        : [],
                  ),
                  child: Text(
                    "Let's UniLink!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
