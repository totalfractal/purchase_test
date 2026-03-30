import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/paywall_bloc.dart';
import '../bloc/paywall_event.dart';

class PaywallRestoreButton extends StatelessWidget {
  const PaywallRestoreButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () =>
          context.read<PaywallBloc>().add(const RestoreRequested()),
      child: const Text('Restore purchases'),
    );
  }
}
