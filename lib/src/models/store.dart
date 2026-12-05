part of 'meta.dart';

/// Store-level public settings.
///
/// Source: `packages/sdk/src/types/generated/Store.ts` (6.0.5 adds
/// `meta_keywords`, `logo_url`, socials and `customer_support_email`);
/// SPEC `store.yaml#/components/schemas/Store`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Store with _$Store {
  const Store._();

  /// Creates the store settings record.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Store({
    required String id,
    required String name,
    String? seoTitle,
    String? metaDescription,
    String? metaKeywords,
    String? facebook,
    String? twitter,
    String? instagram,
    String? customerSupportEmail,
    String? logoUrl,
  }) = _Store;

  /// Parses the store settings from their JSON shape.
  factory Store.fromJson(Map<String, Object?> json) => _$StoreFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Store name.
  @override
  String get name;

  /// SEO title override, when set.
  @override
  String? get seoTitle;

  /// Meta description, when set.
  @override
  String? get metaDescription;

  /// Meta keywords, when set.
  @override
  String? get metaKeywords;

  /// Facebook page, as entered by the merchant: a handle or a full URL.
  @override
  String? get facebook;

  /// X (Twitter) account, as entered by the merchant: a handle or a full URL.
  @override
  String? get twitter;

  /// Instagram account, as entered by the merchant: a handle or a full URL.
  @override
  String? get instagram;

  /// Customer support email, when set.
  @override
  String? get customerSupportEmail;

  /// Logo URL, when set.
  @override
  String? get logoUrl;

  /// Serializes the store settings back to their JSON shape.
}
