part of 'params_auth.dart';

/// Body for `POST /password_resets` (request reset email).
///
/// Verified (contract §1, flows §H): `{email}` plus redirect fields; always
/// `202 {message}` (anti-enumeration). Auth: KEY only. Exact redirect field
/// names are unknown (open-questions Q7) — they travel via [extra] or the
/// explicit [redirectUrl] alias.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class RequestPasswordResetParams with _$RequestPasswordResetParams {
  const RequestPasswordResetParams._();

  /// Creates password-reset request parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory RequestPasswordResetParams({
    @JsonKey(includeIfNull: false) required String email,
    @JsonKey(includeIfNull: false) String? redirectUrl,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _RequestPasswordResetParams;

  /// Account email.
  @override
  String get email;

  /// Redirect URL appended with the reset token, when the storefront uses one.
  @override
  String? get redirectUrl;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$RequestPasswordResetParamsToJson(this as _RequestPasswordResetParams),
    ...extra,
  };
}
