part of 'params_orders.dart';

/// One claimed unit on a claim.
///
/// Source: `packages/sdk/src/types/generated/ClaimLineItem.ts`. The
/// expanded `variant` is kept raw (see library docs).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ClaimLineItem with _$ClaimLineItem {
  const ClaimLineItem._();

  /// Creates a claim line item.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ClaimLineItem({
    required String id,
    required int quantity,
    required bool sendReplacement,
    String? description,
    String? refundAmount,
    String? paidAmount,
    String? preTaxAmount,
    String? includedTaxTotal,
    String? additionalTaxTotal,
    String? taxTotal,
    String? variantId,
    String? replacementVariantId,
    String? lineItemId,
    Map<String, Object?>? variant,
  }) = _ClaimLineItem;

  /// Parses a claim line item from its JSON shape.
  factory ClaimLineItem.fromJson(Map<String, Object?> json) =>
      _$ClaimLineItemFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Claimed quantity.
  @override
  int get quantity;

  /// Whether a replacement unit is sent.
  @override
  bool get sendReplacement;

  /// What is wrong with the item, when reported.
  @override
  String? get description;

  /// Refund amount, decimal string, when reported.
  @override
  String? get refundAmount;

  /// Paid amount, decimal string, when reported.
  @override
  String? get paidAmount;

  /// Pre-tax amount, decimal string, when reported.
  @override
  String? get preTaxAmount;

  /// Included tax total, decimal string, when reported.
  @override
  String? get includedTaxTotal;

  /// Added tax total, decimal string, when reported.
  @override
  String? get additionalTaxTotal;

  /// Tax total, decimal string, when reported.
  @override
  String? get taxTotal;

  /// Claimed variant id, when reported.
  @override
  String? get variantId;

  /// Replacement variant id, when set.
  @override
  String? get replacementVariantId;

  /// Originating line item id, when reported.
  @override
  String? get lineItemId;

  /// Expanded variant, when requested via `expand`. Kept raw.
  @override
  Map<String, Object?>? get variant;

  /// Serializes this line item back to its JSON shape.
}
