part of 'carts.dart';

/// A checkout that completed as a multi-seller order group.
final class CompletedOrderGroup extends CompletedCheckout {
  /// Creates an order-group result.
  const CompletedOrderGroup(this.group);

  /// The order group, holding one order per seller.
  final OrderGroup group;
}
