import 'package:flutter/material.dart';
import 'package:myapp/app_color.dart';
import 'package:myapp/splash/loginscreen.dart';

class VerifyBadgePage extends StatefulWidget {
  const VerifyBadgePage({super.key});

  @override
  State<VerifyBadgePage> createState() => _VerifyBadgePageState();
}

class _VerifyBadgePageState extends State<VerifyBadgePage> {
  bool selfieTaken = false;
  bool idTaken = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          'Verify Your Badge',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/pic/circle_logo.png',
                height: isMobile ? 100 : 120,
              ),
              const SizedBox(height: 20),
              const Text(
                "Verify your identity to get the official UniLink badge",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 36),

              _buildTakePictureCard(
                title: "1. Take a Selfie",
                subtitle: "Take a clear picture of your face",
                taken: selfieTaken,
                onPressed: () {
                  setState(() {
                    selfieTaken = true;
                  });
                },
              ),
              const SizedBox(height: 24),
              _buildTakePictureCard(
                title: "2. Take Picture of ID Card",
                subtitle: "Capture your college ID card clearly",
                taken: idTaken,
                onPressed: () {
                  setState(() {
                    idTaken = true;
                  });
                },
              ),
              const SizedBox(height: 40),

              // Continue Button
              ElevatedButton(
                onPressed: (selfieTaken && idTaken)
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const UnilinkApp()),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor: Colors.grey[800],
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTakePictureCard({
    required String title,
    required String subtitle,
    required bool taken,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: taken ? AppColors.primary : Colors.white24,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(color: Colors.white60)),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(
              taken ? Icons.check_circle : Icons.camera_alt,
              color: Colors.white,
            ),
            label: Text(
              taken ? "Picture Taken" : "Take Picture",
              style: const TextStyle(color: Colors.white),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
