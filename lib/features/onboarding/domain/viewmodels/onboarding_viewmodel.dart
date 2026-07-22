import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/routing/route_names.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController pageController = PageController();
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void onPageChanged(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void nextPage(BuildContext context) {
    if (_currentIndex < 3) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding(context);
    }
  }

  Future<void> completeOnboarding(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    // Saving isOnboardingCompleted to true, which corresponds to isFirstTime = false
    await prefs.setBool('isOnboardingCompleted', true);

    if (!context.mounted) return;
    Navigator.pushReplacementNamed(context, RouteNames.login);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
