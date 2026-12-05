part of 'meta.dart';

/// A market: currency + locales + countries served together.
///
/// Source: `packages/sdk/src/types/generated/Market.ts`;
/// SPEC `store.yaml#/components/schemas/Market`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Market with _$Market {
  const Market._();

  /// Creates a market.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Market({
    required String id,
    required String name,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    @JsonKey(unknownEnumValue: LocaleCode.unknown)
    required LocaleCode defaultLocale,
    required bool taxInclusive,
    @JsonKey(name: 'default') required bool isDefault,
    required List<CountryCode> countryCodes,
    required List<String> countryIsos,
    required List<LocaleCode> supportedLocales,
    @JsonKey(includeIfNull: false) List<Country>? countries,
  }) = _Market;

  /// Parses a market from its JSON shape.
  factory Market.fromJson(Map<String, Object?> json) => _$MarketFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Market name.
  @override
  String get name;

  /// Pricing currency of the market.
  @override
  CurrencyCode get currency;

  /// Default locale of the market.
  @override
  LocaleCode get defaultLocale;

  /// Whether prices of this market already include tax.
  @override
  bool get taxInclusive;

  /// Whether this is the store's default market.
  @override
  bool get isDefault;

  /// Country codes served by this market.
  @override
  List<CountryCode> get countryCodes;

  /// Legacy country ISOs. Deprecated upstream in favor of [countryCodes]
  /// (removal slated for 6.5) but still serialized; kept as plain strings.
  @override
  List<String> get countryIsos;

  /// Locales supported by this market.
  @override
  List<LocaleCode> get supportedLocales;

  /// Expanded countries, when the association was expanded.
  @override
  List<Country>? get countries;

  /// Serializes this market back to its JSON shape.
}
