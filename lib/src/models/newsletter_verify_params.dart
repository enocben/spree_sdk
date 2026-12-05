part of 'params_auth.dart';

/// Body for `POST /newsletter_subscribers/verify`.
///
/// Verified endpoint (contract §6, flows §K): the token comes from the
/// confirmation email. Exact upstream field names are unknown
/// (open-questions Q7); the token is sent under the documented `token`
/// key with the full raw value available via [extra] if the server ever
/// diverges. Auth: KEY only.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class NewsletterVerifyParams with _$NewsletterVerifyParams {
  const NewsletterVerifyParams._();

  /// Creates newsletter-verify parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory NewsletterVerifyParams({
    @JsonKey(includeIfNull: false) required String token,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _NewsletterVerifyParams;

  /// Verification token from the confirmation email.
  @override
  String get token;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$NewsletterVerifyParamsToJson(this as _NewsletterVerifyParams),
    ...extra,
  };
}
