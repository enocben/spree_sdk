part of 'customer.dart';

/// A newsletter subscription linked to a customer.
///
/// Source: `packages/sdk/src/types/generated/NewsletterSubscriber.ts`;
/// SPEC `store.yaml#/components/schemas/NewsletterSubscriber`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class NewsletterSubscriber with _$NewsletterSubscriber {
  const NewsletterSubscriber._();

  /// Creates a newsletter subscriber record.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory NewsletterSubscriber({
    required String id,
    required String email,
    required String createdAt,
    required String updatedAt,
    required bool verified,
    String? verifiedAt,
    String? customerId,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _NewsletterSubscriber;

  /// Parses a subscriber record from its JSON shape.
  factory NewsletterSubscriber.fromJson(Map<String, Object?> json) =>
      _$NewsletterSubscriberFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Subscriber email.
  @override
  String get email;

  /// Creation timestamp, as reported by the API (kept as-is).
  @override
  String get createdAt;

  /// Update timestamp, as reported by the API (kept as-is).
  @override
  String get updatedAt;

  /// Whether the subscription is verified.
  @override
  bool get verified;

  /// Verification timestamp, when set.
  @override
  String? get verifiedAt;

  /// Linked customer id, when linked.
  @override
  String? get customerId;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this record back to its JSON shape.
}
