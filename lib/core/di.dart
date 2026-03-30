import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/onboarding/data/onboarding_repository.dart';
import '../features/paywall/data/paywall_repository.dart';
import 'router.dart';
import 'utils/shared_prefs_helper.dart';

class RootComposition extends StatefulWidget {
  const RootComposition({super.key, required this.prefs, required this.child});

  final SharedPreferences prefs;
  final Widget child;

  @override
  State<RootComposition> createState() => _RootCompositionState();
}

class _RootCompositionState extends State<RootComposition> {
  late final SharedPrefsHelper _prefsHelper;
  late final OnboardingRepository _onboardingRepository;
  late final PaywallRepository _paywallRepository;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _prefsHelper = SharedPrefsHelper(widget.prefs);
    _onboardingRepository = OnboardingRepository(_prefsHelper);
    _paywallRepository = PaywallRepository(_prefsHelper);
    _router = buildRouter(
      onboardingRepository: _onboardingRepository,
      paywallRepository: _paywallRepository,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<OnboardingRepository>.value(value: _onboardingRepository),
        Provider<PaywallRepository>.value(value: _paywallRepository),
        Provider<GoRouter>.value(value: _router),
      ],
      child: widget.child,
    );
  }
}
