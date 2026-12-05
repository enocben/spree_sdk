part of 'product.dart';

/// Availability facet of the filters response.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterAvailability.ts`.
@Freezed(fromJson: true, toJson: false, makeCollectionsUnmodifiable: false)
abstract class ProductFilterAvailability extends ProductFilter
    with _$ProductFilterAvailability {
  const ProductFilterAvailability._() : super();

  /// Creates an availability facet.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterAvailability({
    required String id,
    required List<ProductFilterAvailabilityOption> options,
  }) = _ProductFilterAvailability;

  /// Parses an availability facet from its JSON shape.
  factory ProductFilterAvailability.fromJson(Map<String, Object?> json) =>
      _$ProductFilterAvailabilityFromJson(json);

  /// Facet id.
  @override
  String get id;

  /// Availability options with counts.
  @override
  List<ProductFilterAvailabilityOption> get options;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$ProductFilterAvailabilityToJson(this as _ProductFilterAvailability),
    'type': ProductFilterType.availability.toJson(),
  };
}
