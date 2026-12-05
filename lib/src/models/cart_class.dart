part of 'cart.dart';

/// The active cart (checkout in progress).
///
/// Source: `packages/sdk/src/types/generated/Cart.ts`;
/// SPEC `store.yaml#/components/schemas/Cart`.
/// `checkout_steps` / `state_lock_version` appear only in the TS-SDK mocks
/// (`tests/mocks/handlers.ts`, per contract §4) — not in the serializer type
/// or the SPEC — so they are not modeled here (Limitation).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Cart with _$Cart {
  const Cart._();

  /// Creates a cart.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Cart({
    @JsonKey(includeIfNull: false) String? id,
    String? marketId,
    String? channelId,
    String? preferredStockLocationId,
    String? companyId,
    String? companyName,
    required bool poNumberRequired,
    String? poDocumentFilename,
    int? poDocumentByteSize,
    required String number,
    required String token,
    String? email,
    String? customerNote,
    String? poNumber,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    @JsonKey(unknownEnumValue: LocaleCode.unknown) LocaleCode? locale,
    required int totalQuantity,
    required List<CartWarning> warnings,
    String? couponCode,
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
    required String currentStep,
    required List<String> completedSteps,
    required List<CheckoutRequirement> requirements,
    String? orderMinimum,
    String? orderMinimumShortfall,
    bool? belowOrderMinimum,
    FreightSummary? freightSummary,
    required bool shippingEqBillingAddress,
    required List<AppliedPromotion> discounts,
    required List<Fee> fees,
    required List<LineItem> items,
    required List<Fulfillment> fulfillments,
    Address? billingAddress,
    Address? shippingAddress,
    required List<PaymentMethod> paymentMethods,
    GiftCard? giftCard,
    Market? market,
  }) = _Cart;

  /// Parses a cart from its JSON shape.
  factory Cart.fromJson(Map<String, Object?> json) => _$CartFromJson(json);

  /// Owning market id, when set.
  @override
  String? get marketId;

  /// Owning channel id, when set.
  @override
  String? get channelId;

  /// Preferred stock location id, when set.
  @override
  String? get preferredStockLocationId;

  /// Owning company id, when set.
  @override
  String? get companyId;

  /// Owning company name, when set.
  @override
  String? get companyName;

  /// Whether a PO number is required to complete checkout.
  @override
  bool get poNumberRequired;

  /// Uploaded PO document file name, when set.
  @override
  String? get poDocumentFilename;

  /// Uploaded PO document size in bytes, when reported.
  @override
  int? get poDocumentByteSize;

  /// Cart number. Deprecated upstream in favor of `id` — a cart has no
  /// order number — but still serialized; kept as a plain field.
  @override
  String get number;

  /// Guest cart token (sent as `x-spree-token` via `spreeToken`).
  @override
  String get token;

  /// Customer email, when set.
  @override
  String? get email;

  /// Customer note, when set.
  @override
  String? get customerNote;

  /// Purchase-order number, when set.
  @override
  String? get poNumber;

  /// Cart currency.
  @override
  CurrencyCode get currency;

  /// Cart locale, when set.
  @override
  LocaleCode? get locale;

  /// Total item quantity.
  @override
  int get totalQuantity;

  /// Problems found with the cart (e.g. stock changes).
  @override
  List<CartWarning> get warnings;

  /// Applied coupon code, when set.
  @override
  String? get couponCode;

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

  /// Whether store credit covers the cart.
  @override
  bool get coveredByStoreCredit;

  /// Payments on the cart.
  @override
  List<Payment> get payments;

  /// Discounts, fees and added tax together, decimal string.
  @override
  String? get adjustmentTotal;

  /// Current checkout step.
  @override
  String get currentStep;

  /// Completed checkout steps.
  @override
  List<String> get completedSteps;

  /// What is still missing before the cart can be completed.
  @override
  List<CheckoutRequirement> get requirements;

  /// Order minimum, decimal string, when enforced.
  @override
  String? get orderMinimum;

  /// Shortfall below the order minimum, decimal string.
  @override
  String? get orderMinimumShortfall;

  /// Whether the cart is below the order minimum.
  @override
  bool? get belowOrderMinimum;

  /// Freight summary, for carton/pallet shipping.
  @override
  FreightSummary? get freightSummary;

  /// Whether the shipping address equals the billing address.
  @override
  bool get shippingEqBillingAddress;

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

  /// Payment methods available on the cart.
  @override
  List<PaymentMethod> get paymentMethods;

  /// Applied gift card, when set.
  @override
  GiftCard? get giftCard;

  /// Expanded market, when requested via `expand`.
  @override
  Market? get market;

  /// Serializes this cart back to its JSON shape.
}
