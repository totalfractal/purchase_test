import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/adaptive_page_shell.dart';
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
      create: (context) => PaywallBloc(repository: context.read<PaywallRepository>()),
      child: const _PaywallView(),
    );
  }
}

enum _Plan { annual, monthly }

class _PaywallView extends StatefulWidget {
  const _PaywallView();

  @override
  State<_PaywallView> createState() => _PaywallViewState();
}

class _PaywallViewState extends State<_PaywallView> {
  _Plan _selectedPlan = _Plan.annual;

  @override
  Widget build(BuildContext context) {
    final double scale = (MediaQuery.sizeOf(context).width / 390).clamp(0.85, 1.4);

    return BlocListener<PaywallBloc, PaywallState>(
      listener: (context, state) {
        if (state is PaywallSuccess || state is PaywallSkipped) {
          context.go(AppRoutes.home);
        }
        if (state is PaywallFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: AdaptivePageShell(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  Text('Unlock Premium', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                  SizedBox(height: 8 * scale),
                  Text(
                    'Get full access to all features.',
                    style: Theme.of(context).textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 32 * scale),
                  PaywallProductTile(
                    title: 'Annual',
                    price: '\$49.99 / year',
                    isSelected: _selectedPlan == _Plan.annual,
                    onTap: () => setState(() => _selectedPlan = _Plan.annual),
                  ),
                  SizedBox(height: 12 * scale),
                  PaywallProductTile(
                    title: 'Monthly',
                    price: '\$9.99 / month',
                    isSelected: _selectedPlan == _Plan.monthly,
                    onTap: () => setState(() => _selectedPlan = _Plan.monthly),
                  ),
                  const Spacer(),
                  BlocBuilder<PaywallBloc, PaywallState>(
                    builder: (context, state) {
                      return FilledButton(
                        onPressed: state is PaywallLoading
                            ? null
                            : () => context.read<PaywallBloc>().add(const PurchaseRequested()),
                        child: state is PaywallLoading
                            ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                            : const Text('Continue'),
                      );
                    },
                  ),
                  SizedBox(height: 12 * scale),
                  const PaywallRestoreButton(),
                  SizedBox(height: 4 * scale),
                  BlocBuilder<PaywallBloc, PaywallState>(
                    builder: (context, state) {
                      return TextButton(
                        onPressed: state is PaywallLoading
                            ? null
                            : () => context.read<PaywallBloc>().add(const SkipRequested()),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.4),
                        ),
                        child: const Text('Continue without subscription'),
                      );
                    },
                  ),
                  SizedBox(height: 16 * scale),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
