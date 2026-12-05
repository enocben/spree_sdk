part of 'product.dart';

/// Price-range facet of the filters response.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterPriceRange.ts`.
@Freezed(fromJson: true, toJson: false, makeCollectionsUnmodifiable: false)
abstract class ProductFilterPriceRange extends ProductFilter
    with _$ProductFilterPriceRange {
  const ProductFilterPriceRange._() : super();

  /// Creates a price-range facet.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterPriceRange({
    required String id,
    required String min,
    required String max,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
  }) = _ProductFilterPriceRange;

  /// Parses a price-range facet from its JSON shape.
  factory ProductFilterPriceRange.fromJson(Map<String, Object?> json) =>
      _$ProductFilterPriceRangeFromJson(json);

  /// Facet id.
  @override
  String get id;

  /// Minimum bound, decimal string.
  @override
  String get min;

  /// Maximum bound, decimal string.
  @override
  String get max;

  /// Pricing currency of the bounds.
  @override
  CurrencyCode get currency;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$ProductFilterPriceRangeToJson(this as _ProductFilterPriceRange),
    'type': ProductFilterType.priceRange.toJson(),
  };
}
