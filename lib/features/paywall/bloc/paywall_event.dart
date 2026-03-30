sealed class PaywallEvent {
  const PaywallEvent();
}

final class PurchaseRequested extends PaywallEvent {
  const PurchaseRequested();
}

final class RestoreRequested extends PaywallEvent {
  const RestoreRequested();
}

final class SkipRequested extends PaywallEvent {
  const SkipRequested();
}
