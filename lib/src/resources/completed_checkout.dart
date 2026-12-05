part of 'carts.dart';

/// Result of `POST /carts/{id}/complete`: either one [Order] or the
/// [OrderGroup] a multi-seller cart was divided into.
///
/// Narrowed with [isOrderGroup], the direct Dart port of `isOrderGroup`
/// in `packages/sdk/src/order-group.ts` (verified: the group payload
/// carries the `orders` key, which a single order never has).
sealed class CompletedCheckout {
  /// Creates a checkout result.
  const CompletedCheckout();

  /// Parses a `complete` response, narrowing on the `orders` key.
  factory CompletedCheckout.fromJson(Map<String, Object?> json) {
    if (isOrderGroup(json)) {
      return CompletedOrderGroup(OrderGroup.fromJson(json));
    }
    return CompletedOrder(Order.fromJson(json));
  }
}
