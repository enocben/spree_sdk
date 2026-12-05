part of 'params_auth.dart';

/// Body for address create (`POST /customers/me/addresses`) and update
/// (`PATCH /customers/me/addresses/{id}`).
///
/// Verified endpoints + auth (contract §7: KEY+JWT); the upstream
/// `AddressCreateParams` / `AddressUpdateParams` field lists are unknown
/// (open-questions Q7). Only the documented `Address` serializer fields
/// (SPEC `store.yaml#/components/schemas/Address`, also used by the cart
/// models) are explicit; everything else travels via [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class AddressParams with _$AddressParams {
  const AddressParams._();

  /// Creates address parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory AddressParams({
    @JsonKey(includeIfNull: false) String? label,
    @JsonKey(includeIfNull: false) String? firstName,
    @JsonKey(includeIfNull: false) String? lastName,
    @JsonKey(includeIfNull: false) String? address1,
    @JsonKey(includeIfNull: false) String? address2,
    @JsonKey(includeIfNull: false) String? city,
    @JsonKey(includeIfNull: false) String? postalCode,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) String? company,
    @JsonKey(includeIfNull: false) String? countryIso,
    @JsonKey(includeIfNull: false) String? stateName,
    @JsonKey(includeIfNull: false) String? stateAbbr,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _AddressParams;

  /// Address-book label.
  @override
  String? get label;

  /// First name.
  @override
  String? get firstName;

  /// Last name.
  @override
  String? get lastName;

  /// Street line 1.
  @override
  String? get address1;

  /// Street line 2.
  @override
  String? get address2;

  /// City.
  @override
  String? get city;

  /// Postal code.
  @override
  String? get postalCode;

  /// Phone number.
  @override
  String? get phone;

  /// Company.
  @override
  String? get company;

  /// ISO country code (SPEC `country_iso`).
  @override
  String? get countryIso;

  /// State name (SPEC `state_name`).
  @override
  String? get stateName;

  /// State abbreviation (SPEC `state_abbr`, deprecated upstream).
  @override
  String? get stateAbbr;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$AddressParamsToJson(this as _AddressParams),
    ...extra,
  };
}
