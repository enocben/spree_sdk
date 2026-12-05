part of 'product.dart';

/// Response of `GET /products/filters`: facets and sort options describing
/// the current listing.
///
/// Source: `packages/sdk/src/types/generated/ProductFilters.ts`;
/// SPEC `store.yaml#/components/schemas/ProductFilters`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ProductFiltersResponse with _$ProductFiltersResponse {
  const ProductFiltersResponse._();

  /// Creates a filters response.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFiltersResponse({
    required String id,
    required String defaultSort,
    required int totalCount,
    @JsonKey(fromJson: _productFiltersFromJson, toJson: _productFiltersToJson)
    required List<ProductFilter> filters,
    required List<ProductFilterSortOption> sortOptions,
  }) = _ProductFiltersResponse;

  /// Parses a filters response from its JSON shape.
  factory ProductFiltersResponse.fromJson(Map<String, Object?> json) =>
      _$ProductFiltersResponseFromJson(json);

  /// Response id.
  @override
  String get id;

  /// Default sort key.
  @override
  String get defaultSort;

  /// Total matching product count.
  @override
  int get totalCount;

  /// Facets describing the listing.
  @override
  List<ProductFilter> get filters;

  /// Available sort options.
  @override
  List<ProductFilterSortOption> get sortOptions;

  /// Serializes this response back to its JSON shape.
}
