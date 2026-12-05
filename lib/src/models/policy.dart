part of 'meta.dart';

/// A store/seller policy page (terms, returns, …).
///
/// Source: `packages/sdk/src/types/generated/Policy.ts`;
/// SPEC `store.yaml#/components/schemas/Policy`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Policy with _$Policy {
  const Policy._();

  /// Creates a policy.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Policy({
    required String id,
    required String name,
    required String slug,
    String? body,
    String? bodyHtml,
    required String updatedAt,
  }) = _Policy;

  /// Parses a policy from its JSON shape.
  factory Policy.fromJson(Map<String, Object?> json) => _$PolicyFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Policy name.
  @override
  String get name;

  /// URL slug.
  @override
  String get slug;

  /// Plain-text body, when set.
  @override
  String? get body;

  /// Rendered HTML body, when set.
  @override
  String? get bodyHtml;

  /// Last update timestamp, as reported by the API (kept as-is).
  @override
  String get updatedAt;

  /// Serializes this policy back to its JSON shape.
}
