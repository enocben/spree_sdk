part of 'cart.dart';

/// One selectable delivery rate of a fulfillment.
///
/// Source: `packages/sdk/src/types/generated/DeliveryRate.ts`;
/// SPEC `store.yaml#/components/schemas/DeliveryRate`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class DeliveryRate with _$DeliveryRate {
  const DeliveryRate._();

  /// Creates a delivery rate.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory DeliveryRate({
    required String id,
    required String deliveryMethodId,
    required String name,
    required bool selected,
    String? cost,
    String? total,
    String? additionalTaxTotal,
    String? includedTaxTotal,
    String? taxTotal,
    String? carrier,
    String? serviceLevel,
    String? estimatedDeliveryDate,
    required bool unpriced,
    FreightSummary? freightSummary,
    required DeliveryMethod deliveryMethod,
  }) = _DeliveryRate;

  /// Parses a delivery rate from its JSON shape.
  factory DeliveryRate.fromJson(Map<String, Object?> json) =>
      _$DeliveryRateFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning delivery method id.
  @override
  String get deliveryMethodId;

  /// Rate name.
  @override
  String get name;

  /// Whether this rate is currently selected.
  @override
  bool get selected;

  /// Rate cost, decimal string, when reported.
  @override
  String? get cost;

  /// Rate total, decimal string, when reported.
  @override
  String? get total;

  /// Tax added on top, decimal string, when reported.
  @override
  String? get additionalTaxTotal;

  /// Tax included in the cost, decimal string, when reported.
  @override
  String? get includedTaxTotal;

  /// Total tax, decimal string, when reported.
  @override
  String? get taxTotal;

  /// Carrier, when reported.
  @override
  String? get carrier;

  /// Service level, when reported.
  @override
  String? get serviceLevel;

  /// Estimated delivery date, when reported.
  @override
  String? get estimatedDeliveryDate;

  /// Whether the rate is unpriced.
  @override
  bool get unpriced;

  /// Freight summary, for carton/pallet shipping.
  @override
  FreightSummary? get freightSummary;

  /// The delivery method of this rate.
  @override
  DeliveryMethod get deliveryMethod;

  /// Serializes this rate back to its JSON shape.
}
