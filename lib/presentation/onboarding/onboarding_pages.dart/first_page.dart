import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class FirstPageOnboarding extends StatelessWidget {
  const FirstPageOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Welcome to FakeStore!',
            textAlign: TextAlign.center,
            textScaler: TextScaler.linear(2),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Lottie.asset('assets/shop-icon_first_page.json'),
        ],
      ),
    );
  }
}
