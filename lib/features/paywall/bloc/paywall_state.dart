import 'package:equatable/equatable.dart';

sealed class PaywallState extends Equatable {
  const PaywallState();

  @override
  List<Object?> get props => [];
}

final class PaywallInitial extends PaywallState {
  const PaywallInitial();
}

final class PaywallLoading extends PaywallState {
  const PaywallLoading();
}

final class PaywallSuccess extends PaywallState {
  const PaywallSuccess();
}

final class PaywallSkipped extends PaywallState {
  const PaywallSkipped();
}

final class PaywallFailure extends PaywallState {
  const PaywallFailure({required this.message});

  final String message;

  @override
  List<Object?> get props => [message];
}
