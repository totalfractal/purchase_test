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
    final double scale = (MediaQuery.sizeOf(context).width / 390).clamp(0.85, 1.4);
    final data = _steps[step];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32 * scale),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            data.title,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16 * scale),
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
