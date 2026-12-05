part of 'product.dart';

/// One sort option of the filters response.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterSortOption.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ProductFilterSortOption with _$ProductFilterSortOption {
  const ProductFilterSortOption._();

  /// Creates a sort option.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterSortOption({required String id, String? label}) =
      _ProductFilterSortOption;

  /// Parses a sort option from its JSON shape.
  factory ProductFilterSortOption.fromJson(Map<String, Object?> json) =>
      _$ProductFilterSortOptionFromJson(json);

  /// Sort key.
  @override
  String get id;

  /// Merchant-facing label, when set.
  @override
  String? get label;

  /// Serializes this sort option back to its JSON shape.
}
