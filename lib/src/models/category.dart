part of 'taxons.dart';

/// A category of the catalog tree.
///
/// Source: `packages/sdk/src/types/generated/Category.ts`;
/// SPEC `store.yaml#/components/schemas/Category`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Category with _$Category {
  const Category._();

  /// Creates a category.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Category({
    required String id,
    required String name,
    required String permalink,
    required int position,
    required int depth,
    String? metaTitle,
    String? metaDescription,
    String? metaKeywords,
    required int childrenCount,
    String? parentId,
    required String description,
    required String descriptionHtml,
    String? imageUrl,
    String? squareImageUrl,
    required bool isRoot,
    required bool isChild,
    required bool isLeaf,
    Category? parent,
    @JsonKey(includeIfNull: false) List<Category>? children,
    @JsonKey(includeIfNull: false) List<Category>? ancestors,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Category;

  /// Parses a category from its JSON shape.
  factory Category.fromJson(Map<String, Object?> json) =>
      _$CategoryFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Category name.
  @override
  String get name;

  /// URL permalink (used by `categories.get` in place of the id).
  @override
  String get permalink;

  /// Sort position among siblings.
  @override
  int get position;

  /// Depth in the category tree.
  @override
  int get depth;

  /// SEO title override, when set.
  @override
  String? get metaTitle;

  /// Meta description, when set.
  @override
  String? get metaDescription;

  /// Meta keywords, when set.
  @override
  String? get metaKeywords;

  /// Number of direct children.
  @override
  int get childrenCount;

  /// Parent id, `null` for roots.
  @override
  String? get parentId;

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

  /// Whether this is a tree root.
  @override
  bool get isRoot;

  /// Whether this has a parent.
  @override
  bool get isChild;

  /// Whether this has no children.
  @override
  bool get isLeaf;

  /// Expanded parent, when requested via `expand`.
  @override
  Category? get parent;

  /// Expanded children, when requested via `expand`.
  @override
  List<Category>? get children;

  /// Expanded ancestors, when requested via `expand`.
  @override
  List<Category>? get ancestors;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this category back to its JSON shape.
}
