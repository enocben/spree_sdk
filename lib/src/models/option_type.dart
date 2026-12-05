part of 'product.dart';

/// A product option type (e.g. size, color).
///
/// Source: `packages/sdk/src/types/generated/OptionType.ts`;
/// SPEC `store.yaml#/components/schemas/OptionType`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class OptionType with _$OptionType {
  const OptionType._();

  /// Creates an option type.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory OptionType({
    required String id,
    required String name,
    required String label,
    required int position,
    @JsonKey(unknownEnumValue: OptionTypeKind.unknown)
    required OptionTypeKind kind,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _OptionType;

  /// Parses an option type from its JSON shape.
  factory OptionType.fromJson(Map<String, Object?> json) =>
      _$OptionTypeFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Option type name.
  @override
  String get name;

  /// Merchant-facing label.
  @override
  String get label;

  /// Sort position.
  @override
  int get position;

  /// Presentation kind.
  @override
  OptionTypeKind get kind;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this option type back to its JSON shape.
}
