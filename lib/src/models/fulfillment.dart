part of 'cart.dart';

/// A fulfillment (shipment) of a cart or order.
///
/// Source: `packages/sdk/src/types/generated/Fulfillment.ts`;
/// SPEC `store.yaml#/components/schemas/Fulfillment`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Fulfillment with _$Fulfillment {
  const Fulfillment._();

  /// Creates a fulfillment.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Fulfillment({
    required String id,
    required String number,
    String? tracking,
    String? trackingUrl,
    Map<String, Object?>? pickupPointData,
    String? selectedDeliveryRateId,
    required bool unpriced,
    String? cost,
    String? total,
    String? discountTotal,
    String? additionalTaxTotal,
    String? includedTaxTotal,
    String? taxTotal,
    @JsonKey(unknownEnumValue: FulfillmentStatus.unknown)
    required FulfillmentStatus status,
    @JsonKey(unknownEnumValue: FulfillmentType.unknown)
    required FulfillmentType fulfillmentType,
    String? fulfilledAt,
    String? deliveredAt,
    required List<FulfillmentItem> items,
    required List<Delivery> deliveries,
    required DeliveryMethod deliveryMethod,
    required StockLocation stockLocation,
    required List<DeliveryRate> deliveryRates,
    @JsonKey(includeIfNull: false) List<TaxLine>? taxLines,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Fulfillment;

  /// Parses a fulfillment from its JSON shape.
  factory Fulfillment.fromJson(Map<String, Object?> json) =>
      _$FulfillmentFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Fulfillment number.
  @override
  String get number;

  /// Tracking reference, when reported.
  @override
  String? get tracking;

  /// Tracking URL, when reported.
  @override
  String? get trackingUrl;

  /// Pickup-point payload, when reported (untyped upstream).
  @override
  Map<String, Object?>? get pickupPointData;

  /// Selected delivery rate id, when reported.
  @override
  String? get selectedDeliveryRateId;

  /// Whether the fulfillment is unpriced.
  @override
  bool get unpriced;

  /// Fulfillment cost, decimal string, when reported.
  @override
  String? get cost;

  /// Fulfillment total, decimal string, when reported.
  @override
  String? get total;

  /// Delivery discounts, decimal string, when reported.
  @override
  String? get discountTotal;

  /// Tax added on top, decimal string, when reported.
  @override
  String? get additionalTaxTotal;

  /// Tax included in the cost, decimal string, when reported.
  @override
  String? get includedTaxTotal;

  /// Total tax, decimal string, when reported.
  @override
  String? get taxTotal;

  /// Fulfillment status.
  @override
  FulfillmentStatus get status;

  /// How this fulfillment is delivered.
  @override
  FulfillmentType get fulfillmentType;

  /// Fulfillment timestamp, when reported.
  @override
  String? get fulfilledAt;

  /// Delivery timestamp, when reported.
  @override
  String? get deliveredAt;

  /// Which line items (and units) are in this fulfillment.
  @override
  List<FulfillmentItem> get items;

  /// Carrier deliveries of this fulfillment.
  @override
  List<Delivery> get deliveries;

  /// The delivery method of this fulfillment.
  @override
  DeliveryMethod get deliveryMethod;

  /// The stock location fulfilling this fulfillment.
  @override
  StockLocation get stockLocation;

  /// Selectable delivery rates.
  @override
  List<DeliveryRate> get deliveryRates;

  /// Tax lines, when present.
  @override
  List<TaxLine>? get taxLines;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this fulfillment back to its JSON shape.
}
