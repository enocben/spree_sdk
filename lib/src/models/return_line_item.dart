part of 'params_orders.dart';

/// One returned unit on a return.
///
/// Source: `packages/sdk/src/types/generated/ReturnLineItem.ts`. The
/// expanded `variant` is kept raw (see library docs).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ReturnLineItem with _$ReturnLineItem {
  const ReturnLineItem._();

  /// Creates a return line item.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ReturnLineItem({
    required String id,
    required int quantity,
    required int receivedQuantity,
    required bool resellable,
    String? preTaxAmount,
    String? includedTaxTotal,
    String? additionalTaxTotal,
    String? taxTotal,
    String? refundAmount,
    String? variantId,
    String? lineItemId,
    String? fulfillmentItemId,
    Map<String, Object?>? variant,
  }) = _ReturnLineItem;

  /// Parses a return line item from its JSON shape.
  factory ReturnLineItem.fromJson(Map<String, Object?> json) =>
      _$ReturnLineItemFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Quantity being returned.
  @override
  int get quantity;

  /// Quantity received so far.
  @override
  int get receivedQuantity;

  /// Whether the unit can be resold.
  @override
  bool get resellable;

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

  /// Refund amount, decimal string, when reported.
  @override
  String? get refundAmount;

  /// Returning variant id, when reported.
  @override
  String? get variantId;

  /// Originating line item id, when reported.
  @override
  String? get lineItemId;

  /// Shipped unit coming back (the return identity), when reported.
  @override
  String? get fulfillmentItemId;

  /// Expanded variant, when requested via `expand`. Kept raw.
  @override
  Map<String, Object?>? get variant;

  /// Serializes this line item back to its JSON shape.
}
