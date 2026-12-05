part of 'product.dart';

/// One option value of the option facet.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterOptionValue.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ProductFilterOptionValue with _$ProductFilterOptionValue {
  const ProductFilterOptionValue._();

  /// Creates an option-facet value.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterOptionValue({
    required String id,
    required String name,
    required String label,
    required int position,
    String? colorCode,
    String? imageUrl,
    required int count,
  }) = _ProductFilterOptionValue;

  /// Parses an option-facet value from its JSON shape.
  factory ProductFilterOptionValue.fromJson(Map<String, Object?> json) =>
      _$ProductFilterOptionValueFromJson(json);

  /// Value id.
  @override
  String get id;

  /// Value name.
  @override
  String get name;

  /// Merchant-facing label.
  @override
  String get label;

  /// Sort position.
  @override
  int get position;

  /// Swatch color code, when set.
  @override
  String? get colorCode;

  /// Swatch image URL, when set.
  @override
  String? get imageUrl;

  /// Matching product count.
  @override
  int get count;

  /// Serializes this value back to its JSON shape.
}
