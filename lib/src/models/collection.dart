part of 'taxons.dart';

/// A merchandising collection of products.
///
/// Source: `packages/sdk/src/types/generated/Collection.ts`;
/// SPEC `store.yaml#/components/schemas/Collection`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Collection with _$Collection {
  const Collection._();

  /// Creates a collection.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Collection({
    required String id,
    required String name,
    required String permalink,
    required int position,
    @JsonKey(unknownEnumValue: CollectionSortOrder.unknown)
    required CollectionSortOrder sortOrder,
    String? metaTitle,
    String? metaDescription,
    String? metaKeywords,
    required int productsCount,
    required String description,
    required String descriptionHtml,
    String? imageUrl,
    String? squareImageUrl,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Collection;

  /// Parses a collection from its JSON shape.
  factory Collection.fromJson(Map<String, Object?> json) =>
      _$CollectionFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Collection name.
  @override
  String get name;

  /// URL permalink (used by `collections.get` in place of the id).
  @override
  String get permalink;

  /// Sort position.
  @override
  int get position;

  /// Product ordering inside the collection.
  @override
  CollectionSortOrder get sortOrder;

  /// SEO title override, when set.
  @override
  String? get metaTitle;

  /// Meta description, when set.
  @override
  String? get metaDescription;

  /// Meta keywords, when set.
  @override
  String? get metaKeywords;

  /// Number of products in the collection.
  @override
  int get productsCount;

  /// Plain-text description.
  @override
  String get description;

  /// Rendered HTML description.
  @override
  String get descriptionHtml;

  /// Image URL, when set.
  @override
  String? get imageUrl;

  /// Square-cropped image URL, when set.
  @override
  String? get squareImageUrl;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this collection back to its JSON shape.
}
