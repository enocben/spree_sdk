part of 'auth.dart';

/// The customer embedded in [AuthTokens].
///
/// The TS SDK declares only `{id, email, first_name, last_name}` while the
/// SPEC types this as the full `Customer` schema (open-questions Q4). This
/// class models the documented superset: the SDK fields plus the
/// SPEC-documented customer fields, all SPEC extras nullable so payloads
/// matching either shape parse safely.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AuthUser with _$AuthUser {
  const AuthUser._();

  /// Creates the embedded auth user.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory AuthUser({
    required String id,
    required String email,
    String? firstName,
    String? lastName,
    String? phone,
    bool? acceptsEmailMarketing,
    String? emailMarketingConsentUpdatedAt,
    String? fullName,
    String? availableStoreCreditTotal,
  }) = _AuthUser;

  /// Parses the embedded user from its JSON shape.
  factory AuthUser.fromJson(Map<String, Object?> json) =>
      _$AuthUserFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Customer email.
  @override
  String get email;

  /// First name, when set.
  @override
  String? get firstName;

  /// Last name, when set.
  @override
  String? get lastName;

  /// Phone number (SPEC `Customer.phone`).
  @override
  String? get phone;

  /// Marketing opt-in flag (SPEC `Customer.accepts_email_marketing`).
  @override
  bool? get acceptsEmailMarketing;

  /// Marketing-consent timestamp (SPEC
  /// `Customer.email_marketing_consent_updated_at`).
  @override
  String? get emailMarketingConsentUpdatedAt;

  /// Computed full name (SPEC `Customer.full_name`).
  @override
  String? get fullName;

  /// Usable store-credit total, decimal string (SPEC
  /// `Customer.available_store_credit_total`).
  @override
  String? get availableStoreCreditTotal;

  /// Serializes this user back to its JSON shape.
}
