part of 'params_auth.dart';

/// Body for `POST /newsletter_subscribers`.
///
/// Verified (contract §6, flows §K): optional JWT links the subscription to
/// the customer and auto-verifies on email match; full
/// `CreateNewsletterSubscriberParams` field list is unknown
/// (open-questions Q7) — documented extras travel via [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class NewsletterSubscribeParams with _$NewsletterSubscribeParams {
  const NewsletterSubscribeParams._();

  /// Creates newsletter-subscribe parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory NewsletterSubscribeParams({
    @JsonKey(includeIfNull: false) required String email,
    @JsonKey(includeIfNull: false) String? redirectUrl,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _NewsletterSubscribeParams;

  /// Subscriber email.
  @override
  String get email;

  /// Redirect URL for the confirmation email link, when used.
  @override
  String? get redirectUrl;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$NewsletterSubscribeParamsToJson(this as _NewsletterSubscribeParams),
    ...extra,
  };
}
