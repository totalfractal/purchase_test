import 'package:flutter/material.dart';

class PaywallProductTile extends StatelessWidget {
  const PaywallProductTile({
    super.key,
    required this.title,
    required this.price,
    required this.isHighlighted,
  });

  final String title;
  final String price;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isHighlighted ? colorScheme.primaryContainer : colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHighlighted ? colorScheme.primary : colorScheme.outline,
          width: isHighlighted ? 2 : 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          Text(price, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
