part of 'order.dart';

/// The group a multi-seller checkout divides into, carrying one [Order]
/// per seller.
///
/// Source: `packages/sdk/src/types/generated/OrderGroup.ts`;
/// SPEC `store.yaml#/components/schemas/OrderGroup`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class OrderGroup with _$OrderGroup {
  const OrderGroup._();

  /// Creates an order group.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory OrderGroup({
    required String id,
    required String number,
    String? email,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    String? itemTotal,
    String? displayItemTotal,
    String? discountTotal,
    String? displayDiscountTotal,
    String? taxTotal,
    String? displayTaxTotal,
    String? includedTaxTotal,
    String? additionalTaxTotal,
    String? deliveryTotal,
    String? displayDeliveryTotal,
    String? feeTotal,
    String? displayFeeTotal,
    String? giftCardTotal,
    String? storeCreditTotal,
    String? total,
    String? displayTotal,
    String? amountDue,
    String? displayAmountDue,
    required bool coveredByStoreCredit,
    required List<Payment> payments,
    @JsonKey(unknownEnumValue: OrderFulfillmentStatus.unknown)
    OrderFulfillmentStatus? fulfillmentStatus,
    @JsonKey(unknownEnumValue: OrderPaymentStatus.unknown)
    OrderPaymentStatus? paymentStatus,
    String? completedAt,
    Address? billingAddress,
    Address? shippingAddress,
    required List<Order> orders,
  }) = _OrderGroup;

  /// Parses an order group from its JSON shape.
  factory OrderGroup.fromJson(Map<String, Object?> json) =>
      _$OrderGroupFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Group number.
  @override
  String get number;

  /// Customer email, when reported.
  @override
  String? get email;

  /// Group currency.
  @override
  CurrencyCode get currency;

  /// Line items total before discounts/fees/delivery, decimal string.
  @override
  String? get itemTotal;

  /// Promotion discounts (negative), decimal string.
  @override
  String? get discountTotal;

  /// All tax (included + added), decimal string.
  @override
  String? get taxTotal;

  /// Tax included in prices, decimal string.
  @override
  String? get includedTaxTotal;

  /// Tax added on top of prices, decimal string.
  @override
  String? get additionalTaxTotal;

  /// Delivery cost before delivery discounts, decimal string.
  @override
  String? get deliveryTotal;

  /// All fees, decimal string.
  @override
  String? get feeTotal;

  /// What a gift card pays, decimal string.
  @override
  String? get giftCardTotal;

  /// What store credit pays, decimal string.
  @override
  String? get storeCreditTotal;

  /// Grand total, decimal string.
  @override
  String? get total;

  /// Remainder to pay after payments and store credit, decimal string.
  @override
  String? get amountDue;

  /// Whether store credit covers the group.
  @override
  bool get coveredByStoreCredit;

  /// Payments on the group.
  @override
  List<Payment> get payments;

  /// Aggregate fulfillment status, when reported.
  @override
  OrderFulfillmentStatus? get fulfillmentStatus;

  /// Aggregate payment status, when reported.
  @override
  OrderPaymentStatus? get paymentStatus;

  /// Completion timestamp, when reported.
  @override
  String? get completedAt;

  /// Billing address, when set.
  @override
  Address? get billingAddress;

  /// Shipping address, when set.
  @override
  Address? get shippingAddress;

  /// Per-seller orders of this group.
  @override
  List<Order> get orders;

  /// Serializes this group back to its JSON shape.
}
