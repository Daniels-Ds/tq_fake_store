import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';
import 'package:tq_fake_store/presentation/home.dart';

class ThirdPageOnboarding extends StatelessWidget {
  const ThirdPageOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final homeState = Provider.of<HomeState>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'GO SHOPPING!',
            textAlign: TextAlign.center,
            textScaler: TextScaler.linear(2),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Lottie.asset('assets/cart_third_page.json'),
          ElevatedButton(
            onPressed: () {
              homeState.setOnboardingCompleted(false);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const Home()),
              );
            },
            style: const ButtonStyle(
              minimumSize: WidgetStatePropertyAll(Size(double.infinity, 40)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('GO SHOPPING'),
                const Icon(Icons.arrow_right_alt_rounded),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
