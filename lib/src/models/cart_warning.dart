part of 'cart.dart';

/// A problem found with the cart (e.g. an item removed after a stock change).
///
/// Source: inline `Cart['warnings'][number]`, aliased as `CartWarning` in
/// `packages/sdk/src/types/index.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CartWarning with _$CartWarning {
  const CartWarning._();

  /// Creates a cart warning.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CartWarning({
    required String code,
    required String message,
    String? lineItemId,
    String? variantId,
    int? itemIndex,
  }) = _CartWarning;

  /// Parses a cart warning from its JSON shape.
  factory CartWarning.fromJson(Map<String, Object?> json) =>
      _$CartWarningFromJson(json);

  /// Machine-readable code.
  @override
  String get code;

  /// Human-readable message.
  @override
  String get message;

  /// Affected line item, when reported.
  @override
  String? get lineItemId;

  /// Affected variant, when reported.
  @override
  String? get variantId;

  /// Affected item index, when reported.
  @override
  int? get itemIndex;

  /// Serializes this warning back to its JSON shape.
}
