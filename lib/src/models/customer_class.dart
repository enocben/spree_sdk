part of 'customer.dart';

/// The authenticated customer profile.
///
/// Source: `packages/sdk/src/types/generated/Customer.ts`;
/// SPEC `store.yaml#/components/schemas/Customer`.
/// Also the documented shape of `AuthResponse.user`
/// (SPEC `store.yaml#/components/schemas/AuthResponse`; see open-questions
/// Q4 and `auth.dart` for the narrowed login payload).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Customer with _$Customer {
  const Customer._();

  /// Creates a customer profile.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Customer({
    required String id,
    required String email,
    String? firstName,
    String? lastName,
    String? phone,
    required bool acceptsEmailMarketing,
    String? emailMarketingConsentUpdatedAt,
    required String fullName,
    required String availableStoreCreditTotal,
    required List<Address> addresses,
    Address? defaultBillingAddress,
    Address? defaultShippingAddress,
    NewsletterSubscriber? newsletterSubscriber,
    required List<CustomerGroup> customerGroups,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Customer;

  /// Parses a customer profile from its JSON shape.
  factory Customer.fromJson(Map<String, Object?> json) =>
      _$CustomerFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Customer email.
  @override
  String get email;

  /// First name, when set (SPEC `nullable: true`, required key).
  @override
  String? get firstName;

  /// Last name, when set (SPEC `nullable: true`, required key).
  @override
  String? get lastName;

  /// Phone number, when set (SPEC `nullable: true`, required key).
  @override
  String? get phone;

  /// Marketing opt-in flag.
  @override
  bool get acceptsEmailMarketing;

  /// Marketing-consent timestamp, when set.
  @override
  String? get emailMarketingConsentUpdatedAt;

  /// Computed full name.
  @override
  String get fullName;

  /// Usable store-credit total, decimal string.
  @override
  String get availableStoreCreditTotal;

  /// Address-book entries.
  @override
  List<Address> get addresses;

  /// Default billing address, when set (SPEC `nullable: true`, required key).
  @override
  Address? get defaultBillingAddress;

  /// Default shipping address, when set (SPEC `nullable: true`, required key).
  @override
  Address? get defaultShippingAddress;

  /// Linked newsletter subscription, when present (SPEC `nullable: true`,
  /// required key).
  @override
  NewsletterSubscriber? get newsletterSubscriber;

  /// Customer groups of the customer.
  @override
  List<CustomerGroup> get customerGroups;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this profile back to its JSON shape.
}
