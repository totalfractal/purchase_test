import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/adaptive_page_shell.dart';
import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import '../data/onboarding_repository.dart';
import '../widgets/onboarding_progress_dots.dart';
import '../widgets/onboarding_step_view.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingBloc(repository: context.read<OnboardingRepository>()),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView();

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  final PageController _pageController = PageController();
  int _currentStep = 0;

  static const _totalSteps = 3;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      context.read<OnboardingBloc>().add(const OnboardingCompleted());
    }
  }

  @override
  Widget build(BuildContext context) {
    final double scale = (MediaQuery.sizeOf(context).width / 390).clamp(0.85, 1.4);

    return BlocListener<OnboardingBloc, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingSuccess) {
          context.go(AppRoutes.paywall);
        }
      },
      child: Scaffold(
        body: AdaptivePageShell(
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) => setState(() => _currentStep = index),
                    itemCount: _totalSteps,
                    itemBuilder: (context, index) => OnboardingStepView(step: index),
                  ),
                ),
                OnboardingProgressDots(total: _totalSteps, current: _currentStep),
                SizedBox(height: 16 * scale),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                  child: FilledButton(
                    onPressed: _nextStep,
                    child: Text(_currentStep < _totalSteps - 1 ? 'Next' : 'Get started'),
                  ),
                ),
                SizedBox(height: 32 * scale),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
