part of 'meta.dart';

/// A locale the storefront is translated into.
///
/// Source: `packages/sdk/src/types/generated/Locale.ts`;
/// SPEC `store.yaml#/components/schemas/Locale`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class SpreeLocale with _$SpreeLocale {
  const SpreeLocale._();

  /// Creates a locale.
  ///
  /// Named [SpreeLocale] (rather than `Locale`) so the core package stays
  /// independent of Flutter's `Locale` (AGENTS.md §4/§7).
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory SpreeLocale({
    @JsonKey(unknownEnumValue: LocaleCode.unknown) required LocaleCode code,
    required String name,
    @JsonKey(name: 'default') required bool isDefault,
    required bool rtl,
  }) = _SpreeLocale;

  /// Parses a locale from its JSON shape.
  factory SpreeLocale.fromJson(Map<String, Object?> json) =>
      _$SpreeLocaleFromJson(json);

  /// Locale code.
  @override
  LocaleCode get code;

  /// Locale name. Deprecated upstream in favor of `Intl` display names
  /// (removal slated for 6.5) but still serialized; kept as a plain field.
  @override
  String get name;

  /// Whether this is the store's default locale.
  @override
  bool get isDefault;

  /// Whether this locale reads right-to-left.
  @override
  bool get rtl;

  /// Serializes this locale back to its JSON shape.
}
