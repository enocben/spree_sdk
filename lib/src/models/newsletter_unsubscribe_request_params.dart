part of 'params_auth.dart';

/// Body for `POST /newsletter_subscribers/request_unsubscribe`.
///
/// Verified (contract §6, flows §K): always `202`, `void`
/// (anti-enumeration). Exact upstream fields are unknown
/// (open-questions Q7): email plus `redirect_url`. Auth: KEY only.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class NewsletterUnsubscribeRequestParams
    with _$NewsletterUnsubscribeRequestParams {
  const NewsletterUnsubscribeRequestParams._();

  /// Creates unsubscribe-request parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory NewsletterUnsubscribeRequestParams({
    @JsonKey(includeIfNull: false) required String email,
    @JsonKey(includeIfNull: false) String? redirectUrl,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _NewsletterUnsubscribeRequestParams;

  /// Subscriber email.
  @override
  String get email;

  /// Redirect URL for the unsubscribe email link, when used.
  @override
  String? get redirectUrl;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$NewsletterUnsubscribeRequestParamsToJson(
      this as _NewsletterUnsubscribeRequestParams,
    ),
    ...extra,
  };
}
