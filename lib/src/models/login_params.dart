part of 'params_auth.dart';

/// Body for `POST /auth/login`.
///
/// Verified (contract §1, flows §C): `{provider?='email', email, password}`
/// with provider-dispatched strategies (`Spree.store_authentication_strategies`).
/// Auth: KEY only — no JWT is sent by `POST /auth/login`.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class LoginParams with _$LoginParams {
  const LoginParams._();

  /// Creates login credentials.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory LoginParams({
    @JsonKey(includeIfNull: false) required String email,
    @JsonKey(includeIfNull: false) required String password,
    @JsonKey(includeIfNull: false) @Default('email') String? provider,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _LoginParams;

  /// Customer email.
  @override
  String get email;

  /// Customer password.
  @override
  String get password;

  /// Authentication strategy name (documented default `'email'`).
  @override
  String? get provider;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$LoginParamsToJson(this as _LoginParams),
    ...extra,
  };
}
