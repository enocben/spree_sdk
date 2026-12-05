part of 'product.dart';

/// Base of the `GET /products/filters` response union.
///
/// Parsed via [ProductFilter.parse], which dispatches on the `type`
/// discriminator. Unrecognized `type` values yield [ProductFilterUnknown]
/// (fallback, never a throw), per the unknown-enum rule.
sealed class ProductFilter {
  /// Creates a filter member.
  const ProductFilter();

  /// Parses one filter from its JSON shape, dispatching on `type`.
  factory ProductFilter.parse(Map<String, Object?> json) {
    switch (ProductFilterType.fromJson(json['type'])) {
      case ProductFilterType.priceRange:
        return ProductFilterPriceRange.fromJson(json);
      case ProductFilterType.availability:
        return ProductFilterAvailability.fromJson(json);
      case ProductFilterType.option:
        return ProductFilterOption.fromJson(json);
      case ProductFilterType.category:
        return ProductFilterCategory.fromJson(json);
      case ProductFilterType.unknown:
        return ProductFilterUnknown.fromJson(json);
    }
  }

  /// Serializes this filter back to its JSON shape.
  Map<String, Object?> toJson();
}
