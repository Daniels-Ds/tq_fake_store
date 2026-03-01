import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SecondPageOnboarding extends StatelessWidget {
  const SecondPageOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset('assets/sale_second_page.json'),
          const Text(
            'We have the best prices',
            textAlign: TextAlign.center,
            textScaler: TextScaler.linear(2),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
