part of 'product.dart';

/// Category facet of the filters response.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterCategory.ts`.
@Freezed(fromJson: true, toJson: false, makeCollectionsUnmodifiable: false)
abstract class ProductFilterCategory extends ProductFilter
    with _$ProductFilterCategory {
  const ProductFilterCategory._() : super();

  /// Creates a category facet.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterCategory({
    required String id,
    required List<ProductFilterCategoryOption> options,
  }) = _ProductFilterCategory;

  /// Parses a category facet from its JSON shape.
  factory ProductFilterCategory.fromJson(Map<String, Object?> json) =>
      _$ProductFilterCategoryFromJson(json);

  /// Facet id.
  @override
  String get id;

  /// Category options with counts.
  @override
  List<ProductFilterCategoryOption> get options;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$ProductFilterCategoryToJson(this as _ProductFilterCategory),
    'type': ProductFilterType.category.toJson(),
  };
}
