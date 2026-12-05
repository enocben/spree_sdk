part of 'product.dart';

/// One category option of the category facet.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterCategoryOption.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ProductFilterCategoryOption with _$ProductFilterCategoryOption {
  const ProductFilterCategoryOption._();

  /// Creates a category-facet option.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterCategoryOption({
    required String id,
    required String name,
    required String permalink,
    required int count,
  }) = _ProductFilterCategoryOption;

  /// Parses a category-facet option from its JSON shape.
  factory ProductFilterCategoryOption.fromJson(Map<String, Object?> json) =>
      _$ProductFilterCategoryOptionFromJson(json);

  /// Category id.
  @override
  String get id;

  /// Category name.
  @override
  String get name;

  /// Category permalink.
  @override
  String get permalink;

  /// Matching product count.
  @override
  int get count;

  /// Serializes this option back to its JSON shape.
}
