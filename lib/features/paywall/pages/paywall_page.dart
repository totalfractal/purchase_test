import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../bloc/paywall_bloc.dart';
import '../bloc/paywall_event.dart';
import '../bloc/paywall_state.dart';
import '../data/paywall_repository.dart';
import '../widgets/paywall_product_tile.dart';
import '../widgets/paywall_restore_button.dart';

class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PaywallBloc(
        repository: context.read<PaywallRepository>(),
      ),
      child: const _PaywallView(),
    );
  }
}

class _PaywallView extends StatelessWidget {
  const _PaywallView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaywallBloc, PaywallState>(
      listener: (context, state) {
        if (state is PaywallSuccess) {
          context.go(AppRoutes.home);
        }
        if (state is PaywallFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                Text(
                  'Unlock Premium',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Get full access to all features.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                const PaywallProductTile(
                  title: 'Annual',
                  price: '\$49.99 / year',
                  isHighlighted: true,
                ),
                const SizedBox(height: 12),
                const PaywallProductTile(
                  title: 'Monthly',
                  price: '\$9.99 / month',
                  isHighlighted: false,
                ),
                const Spacer(),
                BlocBuilder<PaywallBloc, PaywallState>(
                  builder: (context, state) {
                    return FilledButton(
                      onPressed: state is PaywallLoading
                          ? null
                          : () => context
                              .read<PaywallBloc>()
                              .add(const PurchaseRequested()),
                      child: state is PaywallLoading
                          ? const SizedBox.square(
                              dimension: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Continue'),
                    );
                  },
                ),
                const SizedBox(height: 12),
                const PaywallRestoreButton(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
