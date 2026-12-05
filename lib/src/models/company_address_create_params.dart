part of 'params_orders.dart';

/// Body for `POST /companies/{id}/addresses`.
///
/// Source: `packages/sdk/src/types/params/CompanyAddressCreateParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompanyAddressCreateParams with _$CompanyAddressCreateParams {
  const CompanyAddressCreateParams._();

  /// Creates company address params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CompanyAddressCreateParams({
    @JsonKey(includeIfNull: false) required String firstName,
    @JsonKey(includeIfNull: false) required String lastName,
    @JsonKey(includeIfNull: false) String? company,
    @JsonKey(includeIfNull: false) required String address1,
    @JsonKey(includeIfNull: false) String? address2,
    @JsonKey(includeIfNull: false) required String city,
    @JsonKey(includeIfNull: false) String? postalCode,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) String? label,
    @JsonKey(unknownEnumValue: CountryCode.unknown)
    required CountryCode countryCode,
    @JsonKey(includeIfNull: false) String? stateCode,
    @JsonKey(includeIfNull: false) String? stateName,
    @JsonKey(includeIfNull: false) String? zipcode,
    @JsonKey(includeIfNull: false) bool? defaultBilling,
    @JsonKey(includeIfNull: false) bool? defaultShipping,
  }) = _CompanyAddressCreateParams;

  /// First name.
  @override
  String get firstName;

  /// Last name.
  @override
  String get lastName;

  /// Company line, when set.
  @override
  String? get company;

  /// Street line 1.
  @override
  String get address1;

  /// Street line 2, when set.
  @override
  String? get address2;

  /// City.
  @override
  String get city;

  /// Postal code, when set.
  @override
  String? get postalCode;

  /// Phone, when set.
  @override
  String? get phone;

  /// Address-book label, when set.
  @override
  String? get label;

  /// ISO 3166-1 alpha-2 code, such as `US`.
  @override
  CountryCode get countryCode;

  /// The state or province abbreviation, such as `NY`, when set.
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
