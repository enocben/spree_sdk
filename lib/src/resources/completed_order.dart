part of 'carts.dart';

/// A checkout that completed as a single order.
final class CompletedOrder extends CompletedCheckout {
  /// Creates a single-order result.
  const CompletedOrder(this.order);

  /// The placed order.
  final Order order;
}
