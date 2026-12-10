
import 'package:flutter/material.dart';
import 'onboarding_page.dart';
import '../theme/app_theme.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  void openOnboarding(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const OnboardingPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0E5),
                borderRadius: BorderRadius.circular(25),
              ),
              child: const Icon(
                Icons.restaurant_menu,
                size: 55,
                color: AppTheme.primaryOrange,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'QuickBite',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryOrange,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Your favourite food, delivered.',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.darkText,
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: () => openOnboarding(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryOrange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
              ),
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}
