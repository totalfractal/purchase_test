import 'package:flutter/material.dart';

class OnboardingStepView extends StatelessWidget {
  const OnboardingStepView({super.key, required this.step});

  final int step;

  static const _steps = [
    (title: 'Welcome', body: 'Discover what the app can do for you.'),
    (title: 'Stay on track', body: 'Build habits and reach your goals.'),
    (title: 'Ready to go', body: 'Unlock the full experience today.'),
  ];

  @override
  Widget build(BuildContext context) {
    final data = _steps[step];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            data.title,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            data.body,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
