import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tq_fake_store/core/theme/app_color.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';
import 'package:tq_fake_store/presentation/home.dart';
import 'package:tq_fake_store/presentation/onboarding/onboarding_pages.dart/first_page.dart';
import 'package:tq_fake_store/presentation/onboarding/onboarding_pages.dart/second_page.dart';
import 'package:tq_fake_store/presentation/onboarding/onboarding_pages.dart/third_page.dart';

class OnboardingScreen extends StatelessWidget {
  final _controller = PageController();
  OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.read<HomeState>();
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 20),
        actions: [_SkipButton(state: state)],
      ),
      body: Column(
        children: [
          _PageViewWidgets(controller: _controller),
          _SmoothIndicator(controller: _controller),
        ],
      ),
    );
  }
}

class _SmoothIndicator extends StatelessWidget {
  const _SmoothIndicator({required PageController controller})
    : _controller = controller;

  final PageController _controller;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: _controller,
      count: 3,
      effect: ExpandingDotsEffect(
        activeDotColor: AppColor.buttonBackgroundColor,
        dotColor: AppColor.secondForegroundColor,
      ),
    );
  }
}

class _PageViewWidgets extends StatelessWidget {
  const _PageViewWidgets({required PageController controller})
    : _controller = controller;

  final PageController _controller;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 700,
        child: PageView(
          controller: _controller,
          children: [
            const FirstPageOnboarding(),
            const SecondPageOnboarding(),
            const ThirdPageOnboarding(),
          ],
        ),
      ),
    );
  }
}

class _SkipButton extends StatelessWidget {
  final HomeState state;
  const _SkipButton({required this.state});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        state.setOnboardingCompleted(false);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const Home()),
        );
      },
      child: Row(children: [Text('Skip'), Icon(Icons.arrow_right_alt_rounded)]),
    );
  }
}
