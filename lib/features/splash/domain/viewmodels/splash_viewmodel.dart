import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/routing/route_names.dart';

class SplashViewModel extends ChangeNotifier {
  Future<void> initializeSplash(BuildContext context) async {
    // Wait for 2 seconds to play animation
    await Future.delayed(const Duration(seconds: 2));

    // Check SharedPreferences for onboarding status
    final prefs = await SharedPreferences.getInstance();
    final bool isOnboardingCompleted = prefs.getBool('isOnboardingCompleted') ?? false;

    // Check if the widget is still mounted before navigating
    if (!context.mounted) return;

    if (isOnboardingCompleted) {
      Navigator.pushReplacementNamed(context, RouteNames.login);
    } else {
      Navigator.pushReplacementNamed(context, RouteNames.onboarding);
    }
  }
}
