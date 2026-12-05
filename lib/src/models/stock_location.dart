part of 'cart.dart';

/// A stock location fulfilling a shipment.
///
/// Source: `packages/sdk/src/types/generated/StockLocation.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class StockLocation with _$StockLocation {
  const StockLocation._();

  /// Creates a stock location.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory StockLocation({
    required String id,
    required String name,
    String? address1,
    String? city,
    String? zipcode,
    @JsonKey(unknownEnumValue: CountryCode.unknown) CountryCode? countryCode,
    String? countryName,
    String? stateCode,
    String? stateText,
    String? countryIso,
    String? stateAbbr,
    int? pickupReadyInMinutes,
    String? pickupInstructions,
  }) = _StockLocation;

  /// Parses a stock location from its JSON shape.
  factory StockLocation.fromJson(Map<String, Object?> json) =>
      _$StockLocationFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Location name.
  @override
  String get name;

  /// Street, when reported.
  @override
  String? get address1;

  /// City, when reported.
  @override
  String? get city;

  /// Postal code, when reported.
  @override
  String? get zipcode;

  /// ISO country code, when reported.
  @override
  CountryCode? get countryCode;

  /// Country name, when reported.
  @override
  String? get countryName;

  /// ISO state code, when reported.
  @override
  String? get stateCode;

  /// State text, when reported.
  @override
  String? get stateText;

  /// Deprecated upstream in favor of [countryCode] (removal slated for
  /// 6.5) but still serialized; kept as a plain field.
  @override
  String? get countryIso;

  /// Deprecated upstream in favor of [stateCode] (removal slated for
  /// 6.5) but still serialized; kept as a plain field.
  @override
  String? get stateAbbr;

  /// Minutes until a pickup is ready, when reported.
  @override
  int? get pickupReadyInMinutes;

  /// Pickup instructions, when set.
  @override
  String? get pickupInstructions;

  /// Serializes this location back to its JSON shape.
}
