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
    final color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: index == current ? 20 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: index == current ? color : color.withAlpha(77),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}
