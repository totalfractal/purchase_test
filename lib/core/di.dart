import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/onboarding/data/onboarding_repository.dart';
import '../features/paywall/data/paywall_repository.dart';
import 'router.dart';
import 'utils/shared_prefs_helper.dart';

Widget buildDependencyTree({
  required SharedPreferences prefs,
  required Widget child,
}) {
  final prefsHelper = SharedPrefsHelper(prefs);
  final onboardingRepository = OnboardingRepository(prefsHelper);
  final paywallRepository = PaywallRepository(prefsHelper);
  final router = buildRouter(
    onboardingRepository: onboardingRepository,
    paywallRepository: paywallRepository,
  );

  return MultiProvider(
    providers: [
      Provider<OnboardingRepository>.value(value: onboardingRepository),
      Provider<PaywallRepository>.value(value: paywallRepository),
      Provider<GoRouter>.value(value: router),
    ],
    child: child,
  );
}
