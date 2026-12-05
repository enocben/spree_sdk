part of 'cart.dart';

/// One line allocation inside a fulfillment.
///
/// Source: inline `Fulfillment['items'][number]` in
/// `packages/sdk/src/types/generated/Fulfillment.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class FulfillmentItem with _$FulfillmentItem {
  const FulfillmentItem._();

  /// Creates a fulfillment line allocation.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory FulfillmentItem({
    required String itemId,
    required String variantId,
    required int quantity,
  }) = _FulfillmentItem;

  /// Parses a fulfillment line allocation from its JSON shape.
  factory FulfillmentItem.fromJson(Map<String, Object?> json) =>
      _$FulfillmentItemFromJson(json);

  /// Line item id.
  @override
  String get itemId;

  /// Variant id.
  @override
  String get variantId;

  /// Allocated quantity.
  @override
  int get quantity;

  /// Serializes this allocation back to its JSON shape.
}
