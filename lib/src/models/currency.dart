part of 'meta.dart';

/// A currency the store prices in.
///
/// Source: `packages/sdk/src/types/generated/Currency.ts`;
/// SPEC `store.yaml#/components/schemas/Currency`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Currency with _$Currency {
  const Currency._();

  /// Creates a currency.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Currency({
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode isoCode,
    required String name,
    required String symbol,
    required int decimalPlaces,
  }) = _Currency;

  /// Parses a currency from its JSON shape.
  factory Currency.fromJson(Map<String, Object?> json) =>
      _$CurrencyFromJson(json);

  /// ISO 4217 code.
  @override
  CurrencyCode get isoCode;

  /// Currency name. Deprecated upstream in favor of `Intl` display names
  /// (removal slated for 6.5) but still serialized; kept as a plain field.
  @override
  String get name;

  /// Currency symbol. Deprecated upstream in favor of `Intl` number formatting
  /// (removal slated for 6.5) but still serialized; kept as a plain field.
  @override
  String get symbol;

  /// Number of decimal places for money in this currency.
  @override
  int get decimalPlaces;

  /// Serializes this currency back to its JSON shape.
}
