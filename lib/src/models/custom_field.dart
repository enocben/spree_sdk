part of 'meta.dart';

/// Data type of a merchant-defined custom field.
///
/// Source: `packages/sdk/src/types/generated/CustomField.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CustomField with _$CustomField {
  const CustomField._();

  /// Creates a custom field value.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CustomField({
    required String id,
    required String label,
    @JsonKey(unknownEnumValue: CustomFieldType.unknown)
    required CustomFieldType fieldType,
    required String key,
    Object? value,
  }) = _CustomField;

  /// Parses a custom field from its JSON shape. Never throws on the
  /// `field_type` value: unrecognized strings map to [CustomFieldType.unknown].
  factory CustomField.fromJson(Map<String, Object?> json) =>
      _$CustomFieldFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Merchant-facing label.
  @override
  String get label;

  /// Declared data type of [value].
  @override
  CustomFieldType get fieldType;

  /// Merchant-defined key.
  @override
  String get key;

  /// The raw value; shape depends on [fieldType] (`json` may be any JSON).
  @override
  Object? get value;

  /// Serializes this custom field back to its JSON shape.
}
