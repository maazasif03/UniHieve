import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/viewmodels/onboarding_viewmodel.dart';

class OnboardingScreenTwo extends StatelessWidget {
  const OnboardingScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingViewModel(),
      child: const _OnboardingContent(),
    );
  }
}

class _OnboardingContent extends StatelessWidget {
  const _OnboardingContent();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<OnboardingViewModel>();
    const bgColor = Color(0xFFDF448F); // Vibrant pink matched from Figma

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Graphic, Title, and Subtitle
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.w(24)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Graphic (Logo)
                  Container(
                    width: context.r(240),
                    height: context.r(240),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(0.12),
                          blurRadius: context.r(60),
                          spreadRadius: context.r(10),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset(
                        'assets/images/uni_hieve_logo.png',
                        width: context.r(150),
                        height: context.r(150),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(height: context.h(48)),
                  // Title
                  Text(
                    'University\nCommunities',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.sp(28),
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: context.w(0.5),
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: context.h(16)),
                  // Subtitle
                  Text(
                    'Find your university, connect with classmates,\nand stay updated with campus events',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: context.sp(15),
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withOpacity(0.9),
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: context.h(120)), // Space for bottom controls
                ],
              ),
            ),
          ),
          
          // Skip Button
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.only(top: context.h(16), right: context.w(24)),
                child: GestureDetector(
                  onTap: () => viewModel.completeOnboarding(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: context.w(20),
                      vertical: context.h(8),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(context.r(20)),
                    ),
                    child: Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: context.sp(14),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom Controls (Dots & Next Button)
          Positioned(
            bottom: context.h(40),
            left: context.w(24),
            right: context.w(24),
            child: Column(
              children: [
                // Dot Indicators (Static for Screen Two: 2nd dot active)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    4, // 4 slides total
                    (index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: context.w(5)),
                      height: context.h(6),
                      width: index == 1 ? context.w(28) : context.w(6),
                      decoration: BoxDecoration(
                        color: index == 1
                            ? Colors.white
                            : Colors.white.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(context.r(4)),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: context.h(32)),
                // Next Button
                SizedBox(
                  width: double.infinity,
                  height: context.h(56),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, RouteNames.onboardingThree);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0F172A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(context.r(16)),
                      ),
                      elevation: 0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Next',
                          style: TextStyle(
                            fontSize: context.sp(16),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: context.w(8)),
                        Icon(Icons.chevron_right, size: context.r(22)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
