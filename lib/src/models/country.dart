part of 'meta.dart';

/// A country the store operates in.
///
/// Source: `packages/sdk/src/types/generated/Country.ts`;
/// SPEC `store.yaml#/components/schemas/Country`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Country with _$Country {
  const Country._();

  /// Creates a country.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Country({
    @JsonKey(unknownEnumValue: CountryCode.unknown) required CountryCode iso,
    required String iso3,
    required String name,
    required bool statesRequired,
    required bool zipcodeRequired,
    @JsonKey(includeIfNull: false) List<State>? states,
    Market? market,
  }) = _Country;

  /// Parses a country from its JSON shape.
  factory Country.fromJson(Map<String, Object?> json) =>
      _$CountryFromJson(json);

  /// ISO 3166-1 alpha-2 code.
  @override
  CountryCode get iso;

  /// ISO 3166-1 alpha-3 code.
  @override
  String get iso3;

  /// Country name. Deprecated upstream in favor of `Intl` display names
  /// (removal slated for 6.5) but still serialized; kept as a plain field.
  @override
  String get name;

  /// Whether an address in this country requires a state.
  @override
  bool get statesRequired;

  /// Whether an address in this country requires a postal code.
  @override
  bool get zipcodeRequired;

  /// Predefined states, when the country has them. Absent (`null`) means the
  /// association was not expanded; an empty list means it has no states.
  @override
  List<State>? get states;

  /// Market this country resolves to, when expanded.
  @override
  Market? get market;

  /// Serializes this country back to its JSON shape.
}
