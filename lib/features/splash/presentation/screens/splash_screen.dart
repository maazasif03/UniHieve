import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/extensions.dart';
import '../../domain/viewmodels/splash_viewmodel.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SplashViewModel(),
      child: const _SplashScreenContent(),
    );
  }
}

class _SplashScreenContent extends StatefulWidget {
  const _SplashScreenContent();

  @override
  State<_SplashScreenContent> createState() => _SplashScreenContentState();
}

class _SplashScreenContentState extends State<_SplashScreenContent> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Setup animation controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    // Start animation
    _controller.forward();

    // Initialize splash logic (2 sec delay + check storage)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashViewModel>().initializeSplash(context);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Matches the vibrant indigo/purple background in the design
    const bgColor = Color(0xFF656AF3); 
    
    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glowing Logo Container
                Container(
                  width: context.r(220),
                  height: context.r(220),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.18),
                        blurRadius: context.r(50),
                        spreadRadius: context.r(15),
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
                SizedBox(height: context.h(24)),
                // App Name
                Text(
                  'UniHive',
                  style: TextStyle(
                    fontSize: context.sp(34),
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: context.w(0.5),
                  ),
                ),
                SizedBox(height: context.h(12)),
                // Subtitle
                Text(
                  'Connect with your university community ✨',
                  style: TextStyle(
                    fontSize: context.sp(14),
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withOpacity(0.95),
                  ),
                ),
                SizedBox(height: context.h(54)),
                // Animated Loading Dots
                const _LoadingDots(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoadingDots extends StatefulWidget {
  const _LoadingDots();

  @override
  State<_LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<_LoadingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(3, (index) {
            // Create a smooth continuous wave effect for the dots
            double value = _controller.value * 3;
            double difference = (value - index).abs();
            
            // Calculate opacity with a falloff
            double opacity = 1.0 - (difference * 0.6).clamp(0.0, 0.7);
            
            // Handle wrapping around for a continuous loop
            if (value < index - 1 || value > index + 1) {
              if (index == 0 && value > 2.0) {
                difference = (value - 3.0 - index).abs();
                opacity = 1.0 - (difference * 0.6).clamp(0.0, 0.7);
              } else if (index == 2 && value < 1.0) {
                difference = (value + 3.0 - index).abs();
                opacity = 1.0 - (difference * 0.6).clamp(0.0, 0.7);
              } else {
                opacity = 0.3;
              }
            }

            return Container(
              margin: EdgeInsets.symmetric(horizontal: context.w(5)),
              width: context.r(8),
              height: context.r(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(opacity),
                shape: BoxShape.circle,
              ),
            );
          }),
        );
      },
    );
  }
}
