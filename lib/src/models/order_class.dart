part of 'order.dart';

/// A completed order.
///
/// Source: `packages/sdk/src/types/generated/Order.ts`;
/// SPEC `store.yaml#/components/schemas/Order`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Order with _$Order {
  const Order._();

  /// Creates an order.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Order({
    String? marketId,
    String? withdrawalPeriodEndsAt,
    required bool withinWithdrawalPeriod,
    required bool shippingEqBillingAddress,
    String? cartId,
    String? channelId,
    String? companyId,
    String? companyName,
    String? poDocumentFilename,
    int? poDocumentByteSize,
    required String number,
    required String email,
    String? customerNote,
    String? poNumber,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    @JsonKey(unknownEnumValue: LocaleCode.unknown) LocaleCode? locale,
    required int totalQuantity,
    String? couponCode,
    @JsonKey(unknownEnumValue: OrderFulfillmentStatus.unknown)
    OrderFulfillmentStatus? fulfillmentStatus,
    @JsonKey(unknownEnumValue: OrderPaymentStatus.unknown)
    OrderPaymentStatus? paymentStatus,
    String? completedAt,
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
    String? adjustmentTotal,
    required List<AppliedPromotion> discounts,
    required List<Fee> fees,
    required List<LineItem> items,
    required List<Fulfillment> fulfillments,
    Address? billingAddress,
    Address? shippingAddress,
    GiftCard? giftCard,
    Market? market,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Order;

  /// Parses an order from its JSON shape.
  factory Order.fromJson(Map<String, Object?> json) => _$OrderFromJson(json);

  /// Owning market id, when set.
  @override
  String? get marketId;

  /// Withdrawal-period end, when reported.
  @override
  String? get withdrawalPeriodEndsAt;

  /// Whether the order is within its withdrawal period.
  @override
  bool get withinWithdrawalPeriod;

  /// Whether the shipping address equals the billing address.
  @override
  bool get shippingEqBillingAddress;

  /// Id of the cart the checkout was placed from, when reported (also
  /// accepted by `orders.get` in place of the order id).
  @override
  String? get cartId;

  /// Owning channel id, when set.
  @override
  String? get channelId;

  /// Owning company id, when set.
  @override
  String? get companyId;

  /// Owning company name, when set.
  @override
  String? get companyName;

  /// Uploaded PO document file name, when set.
  @override
  String? get poDocumentFilename;

  /// Uploaded PO document size in bytes, when reported.
  @override
  int? get poDocumentByteSize;

  /// Order number.
  @override
  String get number;

  /// Customer email.
  @override
  String get email;

  /// Customer note, when set.
  @override
  String? get customerNote;

  /// Purchase-order number, when set.
  @override
  String? get poNumber;

  /// Order currency.
  @override
  CurrencyCode get currency;

  /// Order locale, when set.
  @override
  LocaleCode? get locale;

  /// Total item quantity.
  @override
  int get totalQuantity;

  /// Applied coupon code, when set.
  @override
  String? get couponCode;

  /// Aggregate fulfillment status, when reported.
  @override
  OrderFulfillmentStatus? get fulfillmentStatus;

  /// Aggregate payment status, when reported.
  @override
  OrderPaymentStatus? get paymentStatus;

  /// Completion timestamp, when reported.
  @override
  String? get completedAt;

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

  /// Whether store credit covers the order.
  @override
  bool get coveredByStoreCredit;

  /// Payments on the order.
  @override
  List<Payment> get payments;

  /// Discounts, fees and added tax together, decimal string.
  @override
  String? get adjustmentTotal;

  /// Applied promotions.
  @override
  List<AppliedPromotion> get discounts;

  /// Charged fees.
  @override
  List<Fee> get fees;

  /// Line items.
  @override
  List<LineItem> get items;

  /// Fulfillments (shipments).
  @override
  List<Fulfillment> get fulfillments;

  /// Billing address, when set.
  @override
  Address? get billingAddress;

  /// Shipping address, when set.
  @override
  Address? get shippingAddress;

  /// Applied gift card, when set.
  @override
  GiftCard? get giftCard;

  /// Expanded market, when requested via `expand`.
  @override
  Market? get market;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this order back to its JSON shape.
}
