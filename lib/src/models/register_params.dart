part of 'params_auth.dart';

/// Body for `POST /customers` (registration, auto-login).
///
/// Verified (contract §1, flows §B): `RegisterParams` with at least
/// `{email, password, password_confirmation?, first_name?, last_name?}`;
/// the full upstream field list is unknown (open-questions Q7) — further
/// documented fields travel via [extra]. Auth: KEY only.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class RegisterParams with _$RegisterParams {
  const RegisterParams._();

  /// Creates registration parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory RegisterParams({
    @JsonKey(includeIfNull: false) required String email,
    @JsonKey(includeIfNull: false) required String password,
    @JsonKey(includeIfNull: false) String? passwordConfirmation,
    @JsonKey(includeIfNull: false) String? firstName,
    @JsonKey(includeIfNull: false) String? lastName,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _RegisterParams;

  /// Customer email.
  @override
  String get email;

  /// Customer password.
  @override
  String get password;

  /// Password confirmation, when the storefront sends one.
  @override
  String? get passwordConfirmation;

  /// First name, when collected at registration.
  @override
  String? get firstName;

  /// Last name, when collected at registration.
  @override
  String? get lastName;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$RegisterParamsToJson(this as _RegisterParams),
    ...extra,
  };
}
