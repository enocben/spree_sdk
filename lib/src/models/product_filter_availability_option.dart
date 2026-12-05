part of 'product.dart';

/// One availability option of the availability facet.
///
/// Source:
/// `packages/sdk/src/types/generated/ProductFilterAvailabilityOption.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ProductFilterAvailabilityOption
    with _$ProductFilterAvailabilityOption {
  const ProductFilterAvailabilityOption._();

  /// Creates an availability option.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterAvailabilityOption({
    @JsonKey(unknownEnumValue: StockAvailability.unknown)
    required StockAvailability id,
    required int count,
  }) = _ProductFilterAvailabilityOption;

  /// Parses an availability option from its JSON shape.
  factory ProductFilterAvailabilityOption.fromJson(Map<String, Object?> json) =>
      _$ProductFilterAvailabilityOptionFromJson(json);

  /// Availability value.
  @override
  StockAvailability get id;

  /// Matching product count.
  @override
  int get count;
}
