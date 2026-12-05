part of 'product.dart';

/// One value of a product option type (e.g. `Red` for color).
///
/// Source: `packages/sdk/src/types/generated/OptionValue.ts`;
/// SPEC `store.yaml#/components/schemas/OptionValue`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class OptionValue with _$OptionValue {
  const OptionValue._();

  /// Creates an option value.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory OptionValue({
    required String id,
    required String optionTypeId,
    required String name,
    required String label,
    required int position,
    String? colorCode,
    required String optionTypeName,
    required String optionTypeLabel,
    String? imageUrl,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _OptionValue;

  /// Parses an option value from its JSON shape.
  factory OptionValue.fromJson(Map<String, Object?> json) =>
      _$OptionValueFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning option type id.
  @override
  String get optionTypeId;

  /// Option value name.
  @override
  String get name;

  /// Merchant-facing label.
  @override
  String get label;

  /// Sort position.
  @override
  int get position;

  /// Swatch color code, when set.
  @override
  String? get colorCode;

  /// Denormalized owning option type name.
  @override
  String get optionTypeName;

  /// Denormalized owning option type label.
  @override
  String get optionTypeLabel;

  /// Swatch image URL, when set.
  @override
  String? get imageUrl;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this option value back to its JSON shape.
}
