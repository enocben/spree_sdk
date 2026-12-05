part of 'cart.dart';

/// A digital link attached to a line item or owned by a customer.
///
/// Source: `packages/sdk/src/types/generated/DigitalLink.ts`;
/// SPEC `store.yaml#/components/schemas/DigitalLink`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class DigitalLink with _$DigitalLink {
  const DigitalLink._();

  /// Creates a digital link.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory DigitalLink({
    required String id,
    required int accessCounter,
    required String filename,
    required String contentType,
    required String downloadUrl,
    String? expiresAt,
    required bool authorizable,
    required bool expired,
    required bool accessLimitExceeded,
  }) = _DigitalLink;

  /// Parses a digital link from its JSON shape.
  factory DigitalLink.fromJson(Map<String, Object?> json) =>
      _$DigitalLinkFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Number of recorded accesses.
  @override
  int get accessCounter;

  /// File name.
  @override
  String get filename;

  /// File content type.
  @override
  String get contentType;

  /// Download URL (follow redirects; see contract §7 for the
  /// authenticated `digital_links/{id}` variant).
  @override
  String get downloadUrl;

  /// Expiry timestamp, when set.
  @override
  String? get expiresAt;

  /// Whether authorization is required to download.
  @override
  bool get authorizable;

  /// Whether the link expired.
  @override
  bool get expired;

  /// Whether the access limit was exceeded.
  @override
  bool get accessLimitExceeded;

  /// Serializes this link back to its JSON shape.
}
