import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/onboarding_repository.dart';
import 'onboarding_event.dart';
import 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc({required this.repository})
      : super(const OnboardingInitial()) {
    on<OnboardingCompleted>(_onCompleted);
  }

  final OnboardingRepository repository;

  Future<void> _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    await repository.markComplete();
    emit(const OnboardingSuccess());
  }
}
