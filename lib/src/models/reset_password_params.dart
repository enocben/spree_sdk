part of 'params_auth.dart';

/// Body for `PATCH /password_resets/{token}` (consume reset token,
/// auto-login).
///
/// Verified endpoint + auto-login `AuthTokens` (contract §1, flows §H);
/// exact upstream `ResetPasswordParams` fields are unknown
/// (open-questions Q7). Auth: KEY only.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class ResetPasswordParams with _$ResetPasswordParams {
  const ResetPasswordParams._();

  /// Creates password-reset update parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory ResetPasswordParams({
    @JsonKey(includeIfNull: false) required String password,
    @JsonKey(includeIfNull: false) String? passwordConfirmation,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _ResetPasswordParams;

  /// New password.
  @override
  String get password;

  /// New-password confirmation, when the storefront sends one.
  @override
  String? get passwordConfirmation;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$ResetPasswordParamsToJson(this as _ResetPasswordParams),
    ...extra,
  };
}
