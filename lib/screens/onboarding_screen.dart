// lib/screens/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'main_dashboard_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/icons/3minforgod.png', width: 150), // Your app logo
                const Text('3 MIN GOD', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const MainDashboardScreen(),
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),
              ],
            ),
            ),
        );
    }
}