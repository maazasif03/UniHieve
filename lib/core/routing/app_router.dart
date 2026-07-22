import 'package:flutter/material.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen_one.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen_two.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen_three.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen_four.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/signup_screen.dart';
import '../../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../../features/university/presentation/screens/university_selection_screen.dart';
import '../../features/chat/presentation/screens/chat_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import 'route_names.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteNames.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenOne());
      case RouteNames.onboardingTwo:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenTwo());
      case RouteNames.onboardingThree:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenThree());
      case RouteNames.onboardingFour:
        return MaterialPageRoute(builder: (_) => const OnboardingScreenFour());
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case RouteNames.register:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case RouteNames.universitySelection:
        return MaterialPageRoute(builder: (_) => const UniversitySelectionScreen());
      case RouteNames.adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
      case RouteNames.chat:
        final args = settings.arguments as Map<String, dynamic>?;
        final universityId = args?['universityId'] as String? ?? '';
        final universityName = args?['universityName'] as String? ?? 'Community';
        final memberCount = args?['memberCount'] as int? ?? 0;
        return MaterialPageRoute(
          builder: (_) => ChatScreen(
            universityId: universityId,
            universityName: universityName,
            memberCount: memberCount,
          ),
        );
      case RouteNames.home:
        return MaterialPageRoute(
            builder: (_) => const Scaffold(body: Center(child: Text('Home'))));
      case RouteNames.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
