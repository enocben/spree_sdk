part of 'cart.dart';

/// A postal address: cart address or address-book entry.
///
/// Source: `packages/sdk/src/types/generated/Address.ts`;
/// SPEC `store.yaml#/components/schemas/Address`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Address with _$Address {
  const Address._();

  /// Creates an address.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Address({
    required String id,
    String? label,
    String? firstName,
    String? lastName,
    required String fullName,
    String? address1,
    String? address2,
    String? postalCode,
    String? city,
    String? phone,
    String? company,
    required String countryName,
    @JsonKey(unknownEnumValue: CountryCode.unknown)
    required CountryCode countryCode,
    String? stateText,
    String? stateCode,
    required bool quickCheckout,
    required bool isDefaultBilling,
    required bool isDefaultShipping,
    String? stateAbbr,
    required String countryIso,
    String? stateName,
    AddressOwner? owner,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Address;

  /// Parses an address from its JSON shape.
  factory Address.fromJson(Map<String, Object?> json) =>
      _$AddressFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Address-book label, when set.
  @override
  String? get label;

  /// First name, when set.
  @override
  String? get firstName;

  /// Last name, when set.
  @override
  String? get lastName;

  /// Computed full name.
  @override
  String get fullName;

  /// Street line 1, when set.
  @override
  String? get address1;

  /// Street line 2, when set.
  @override
  String? get address2;

  /// Postal code, when set.
  @override
  String? get postalCode;

  /// City, when set.
  @override
  String? get city;

  /// Phone, when set.
  @override
  String? get phone;

  /// Company, when set.
  @override
  String? get company;

  /// Country name, as reported by the API.
  @override
  String get countryName;

  /// ISO country code.
  @override
  CountryCode get countryCode;

  /// State text, when set.
  @override
  String? get stateText;

  /// ISO state code, when set.
  @override
  String? get stateCode;

  /// Whether this address was created via quick checkout.
  @override
  bool get quickCheckout;

  /// Whether this is the default billing address.
  @override
  bool get isDefaultBilling;

  /// Whether this is the default shipping address.
  @override
  bool get isDefaultShipping;

  /// Deprecated upstream in favor of [stateCode] (removal slated for
  /// 6.5) but still serialized; kept as a plain field.
  @override
  String? get stateAbbr;

  /// Deprecated upstream in favor of [countryCode] (removal slated for
  /// 6.5) but still serialized; kept as a plain field.
  @override
  String get countryIso;

  /// State name, when set.
  @override
  String? get stateName;

  /// Address-book origin, when reported (see contract §4:
  /// `carts.addresses.list`).
  @override
  AddressOwner? get owner;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this address back to its JSON shape.
}
