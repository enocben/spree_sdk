part of 'product.dart';

/// Option facet of the filters response.
///
/// Source: `packages/sdk/src/types/generated/ProductFilterOption.ts`.
@Freezed(fromJson: true, toJson: false, makeCollectionsUnmodifiable: false)
abstract class ProductFilterOption extends ProductFilter
    with _$ProductFilterOption {
  const ProductFilterOption._() : super();

  /// Creates an option facet.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ProductFilterOption({
    required String id,
    required String name,
    required String label,
    @JsonKey(unknownEnumValue: OptionTypeKind.unknown)
    required OptionTypeKind kind,
    required List<ProductFilterOptionValue> options,
  }) = _ProductFilterOption;

  /// Parses an option facet from its JSON shape.
  factory ProductFilterOption.fromJson(Map<String, Object?> json) =>
      _$ProductFilterOptionFromJson(json);

  /// Facet id.
  @override
  String get id;

  /// Option type name.
  @override
  String get name;

  /// Merchant-facing label.
  @override
  String get label;

  /// Presentation kind.
  @override
  OptionTypeKind get kind;

  /// Option values with counts.
  @override
  List<ProductFilterOptionValue> get options;

  @override
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$ProductFilterOptionToJson(this as _ProductFilterOption),
    'type': ProductFilterType.option.toJson(),
  };
}
