import 'package:go_router/go_router.dart';

import '../features/home/pages/home_page.dart';
import '../features/onboarding/pages/onboarding_page.dart';
import '../features/paywall/pages/paywall_page.dart';
import '../features/onboarding/data/onboarding_repository.dart';
import '../features/paywall/data/paywall_repository.dart';
import 'constants/app_constants.dart';

GoRouter buildRouter({
  required OnboardingRepository onboardingRepository,
  required PaywallRepository paywallRepository,
}) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    redirect: (context, state) {
      if (!onboardingRepository.isComplete()) return AppRoutes.onboarding;
      if (!paywallRepository.hasPurchased()) return AppRoutes.paywall;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, s) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.paywall,
        builder: (_, s) => const PaywallPage(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (_, s) => const HomePage(),
      ),
    ],
  );
}
