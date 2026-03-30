import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/paywall_repository.dart';
import 'paywall_event.dart';
import 'paywall_state.dart';

class PaywallBloc extends Bloc<PaywallEvent, PaywallState> {
  PaywallBloc({required this.repository}) : super(const PaywallInitial()) {
    on<PurchaseRequested>(_onPurchaseRequested);
    on<RestoreRequested>(_onRestoreRequested);
    on<SkipRequested>(_onSkipRequested);
  }

  final PaywallRepository repository;

  Future<void> _onPurchaseRequested(
    PurchaseRequested event,
    Emitter<PaywallState> emit,
  ) async {
    emit(const PaywallLoading());
    // TODO: integrate real IAP SDK here
    await repository.markPurchased();
    emit(const PaywallSuccess());
  }

  Future<void> _onRestoreRequested(
    RestoreRequested event,
    Emitter<PaywallState> emit,
  ) async {
    emit(const PaywallLoading());
    // TODO: restore purchases via IAP SDK
    emit(const PaywallInitial());
  }

  void _onSkipRequested(
    SkipRequested event,
    Emitter<PaywallState> emit,
  ) {
    emit(const PaywallSkipped());
  }
}
