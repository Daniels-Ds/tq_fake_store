import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';
import 'package:tq_fake_store/presentation/home.dart';
import 'package:tq_fake_store/presentation/splash/onboarding_screen.dart';

class SplashScreenAnimation extends StatefulWidget {
  const SplashScreenAnimation({super.key});
  @override
  State<SplashScreenAnimation> createState() => _SplashScreenAnimationState();
}

class _SplashScreenAnimationState extends State<SplashScreenAnimation> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final homeState = Provider.of<HomeState>(context, listen: false);
      await homeState.getProduct();

      if (!mounted) return;

      if (!homeState.onboardingCompleted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Home()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => OnboardingScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Center(
        child: Lottie.asset('assets/splash_screen_animation.json', width: 250),
      ),
    );
  }
}
