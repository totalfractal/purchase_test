import 'package:flutter/material.dart';

class OnboardingProgressDots extends StatelessWidget {
  const OnboardingProgressDots({
    super.key,
    required this.total,
    required this.current,
  });

  final int total;
  final int current;

  @override
  Widget build(BuildContext context) {
    final double scale = (MediaQuery.sizeOf(context).width / 390).clamp(0.85, 1.4);
    final double dotHeight = (8 * scale).roundToDouble();
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: EdgeInsets.symmetric(horizontal: 4 * scale),
          width: index == current ? (20 * scale).roundToDouble() : (8 * scale).roundToDouble(),
          height: dotHeight,
          decoration: BoxDecoration(
            color: index == current ? color : color.withAlpha(77),
            borderRadius: BorderRadius.circular(dotHeight / 2),
          ),
        );
      }),
    );
  }
}
