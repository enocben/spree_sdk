part of 'params_orders.dart';

/// Body for `PATCH /companies/{id}/addresses/{id}`.
///
/// Source: `packages/sdk/src/types/params/CompanyAddressUpdateParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompanyAddressUpdateParams with _$CompanyAddressUpdateParams {
  const CompanyAddressUpdateParams._();

  /// Creates company address update params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CompanyAddressUpdateParams({
    @JsonKey(includeIfNull: false) String? firstName,
    @JsonKey(includeIfNull: false) String? lastName,
    @JsonKey(includeIfNull: false) String? company,
    @JsonKey(includeIfNull: false) String? address1,
    @JsonKey(includeIfNull: false) String? address2,
    @JsonKey(includeIfNull: false) String? city,
    @JsonKey(includeIfNull: false) String? postalCode,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) String? label,
    @JsonKey(includeIfNull: false, unknownEnumValue: CountryCode.unknown)
    CountryCode? countryCode,
    @JsonKey(includeIfNull: false) String? stateCode,
    @JsonKey(includeIfNull: false) String? stateName,
    @JsonKey(includeIfNull: false) String? zipcode,
    @JsonKey(includeIfNull: false) bool? defaultBilling,
    @JsonKey(includeIfNull: false) bool? defaultShipping,
  }) = _CompanyAddressUpdateParams;

  /// First name, when set.
  @override
  String? get firstName;

  /// Last name, when set.
  @override
  String? get lastName;

  /// Company line, when set.
  @override
  String? get company;

  /// Street line 1, when set.
  @override
  String? get address1;

  /// Street line 2, when set.
  @override
  String? get address2;

  /// City, when set.
  @override
  String? get city;

  /// Postal code, when set.
  @override
  String? get postalCode;

  /// Phone, when set.
  @override
  String? get phone;

  /// Address-book label, when set.
  @override
  String? get label;

  /// ISO 3166-1 alpha-2 code, when set.
  @override
  CountryCode? get countryCode;

  /// The state or province abbreviation, when set.
  @override
  String? get stateCode;

  /// For countries without states in the database, when set.
  @override
  String? get stateName;

  /// Deprecated: use [postalCode]. Removed in 6.5.
  @override
  String? get zipcode;

  /// True makes this the node's default billing address, false gives that
  /// up, and leaving it out changes nothing.
  @override
  bool? get defaultBilling;

  /// True makes this the node's default shipping address, false gives that
  /// up, and leaving it out changes nothing.
  @override
  bool? get defaultShipping;

  /// Serializes these params to their JSON shape.
}
