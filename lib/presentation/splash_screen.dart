import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';
import 'package:tq_fake_store/presentation/home.dart';

class SplashScreenAnimation extends StatefulWidget {
  const SplashScreenAnimation({super.key});

  @override
  State<SplashScreenAnimation> createState() => _SplashScreenAnimationState();
}

class _SplashScreenAnimationState extends State<SplashScreenAnimation> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final homeState = Provider.of<HomeState>(context, listen: false);
      homeState.getProduct();
      homeState.scrollController.addListener(() {
        homeState.onScroll();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splashIconSize: 300,
      backgroundColor: AppColor.backgroundColor,
      duration: 1500,
      splash: Center(
        child: Lottie.asset('assets/splash_screen_animation.json'),
      ),
      nextScreen: const Home(),
    );
  }
}
