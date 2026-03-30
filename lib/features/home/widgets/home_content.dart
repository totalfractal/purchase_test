import 'package:flutter/material.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Welcome!',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    );
  }
}
