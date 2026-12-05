/// Catalog product models.
///
/// Freezed immutable models with explicit, contract-verified JSON mappings.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * shapes: `packages/sdk/src/types/generated/{Product,Variant,Price,
///   PriceHistory,Media,OptionType,OptionValue,ProductFilters,
///   ProductFilterPriceRange,ProductFilterAvailability,
///   ProductFilterAvailabilityOption,ProductFilterOption,
///   ProductFilterOptionValue,ProductFilterCategory,
///   ProductFilterCategoryOption,ProductFilterSortOption}.ts`;
/// * SPEC `store.yaml#/components/schemas/` for the same names;
/// * contracts: `doc/research/store-api-contract.md` §2
///   (`GET /products`, `GET /products/{id}`, `GET /products/filters`);
/// * money is always a decimal string, never a number
///   (`docs/developer/sdk/configuration.mdx` "Monetary Amounts", verified in
///   `doc/research/upstream-sdk-inventory.md` §4).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'meta.dart';
import 'taxons.dart';

part 'generated/product.freezed.dart';
part 'generated/product.g.dart';
part 'price.dart';
part 'price_history.dart';
part 'media.dart';
part 'option_type.dart';
part 'option_value.dart';
part 'variant.dart';
part 'product_class.dart';
part 'product_filter.dart';
part 'product_filter_price_range.dart';
part 'product_filter_availability_option.dart';
part 'product_filter_availability.dart';
part 'product_filter_option_value.dart';
part 'product_filter_option.dart';
part 'product_filter_category_option.dart';
part 'product_filter_category.dart';
part 'product_filter_unknown.dart';
part 'product_filter_sort_option.dart';
part 'product_filters_response.dart';

(BigInt, int)? _decimalParts(String value) {
  final match = RegExp(r'^([+-]?)(\d+)(?:\.(\d+))?$').firstMatch(value);
  if (match == null) {
    return null;
  }
  final fraction = match.group(3) ?? '';
  return (
    BigInt.parse('${match.group(1)}${match.group(2)}$fraction'),
    fraction.length,
  );
}

List<ProductFilter> _productFiltersFromJson(List<Object?> json) => json
    .map((item) => ProductFilter.parse(item as Map<String, Object?>))
    .toList();

List<Map<String, Object?>> _productFiltersToJson(List<ProductFilter> filters) =>
    filters.map((filter) => filter.toJson()).toList();
