part of 'product.dart';

/// A catalog product.
///
/// Source: `packages/sdk/src/types/generated/Product.ts`;
/// SPEC `store.yaml#/components/schemas/Product`.
///
/// Nullability note: only `id` and `name` are required. Under sparse
/// fieldsets (`fields=…`) the server omits every other attribute —
/// verified live 2026-12-05, where `GET /products?fields=name` returned
/// only `{id, name}` — while `Product.ts` describes full responses only.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Product with _$Product {
  const Product._();

  /// Creates a product.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Product({
    required String id,
    required String name,
    String? slug,
    String? metaTitle,
    String? metaDescription,
    String? metaKeywords,
    int? variantCount,
    String? availableOn,
    String? preorderShipsAt,
    bool? purchasable,
    bool? preorder,
    bool? inStock,
    bool? backorderable,
    bool? available,
    String? description,
    String? descriptionHtml,
    String? defaultVariantId,
    String? buyBoxVariantId,
    String? thumbnailUrl,
    List<String>? tags,
    Price? price,
    Price? originalPrice,
    String? sellerId,
    Seller? seller,
    Media? primaryMedia,
    @JsonKey(includeIfNull: false) List<Media>? media,
    @JsonKey(includeIfNull: false) List<Variant>? variants,
    Variant? defaultVariant,
    @JsonKey(includeIfNull: false) List<OptionType>? optionTypes,
    @JsonKey(includeIfNull: false) List<OptionValue>? optionValues,
    @JsonKey(includeIfNull: false) List<Category>? categories,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
    PriceHistory? priorPrice,
  }) = _Product;

  /// Parses a product from its JSON shape.
  factory Product.fromJson(Map<String, Object?> json) =>
      _$ProductFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Product name.
  @override
  String get name;

  /// URL slug (used by `products.get` in place of the id).
  ///
  /// Nullable: omitted by the server under sparse fieldsets
  /// (`GET /products?fields=name`, verified live 2026-12-05); `Product.ts`
  /// declares it required for full responses.
  @override
  String? get slug;

  /// SEO title override, when set.
  @override
  String? get metaTitle;

  /// Meta description, when set.
  @override
  String? get metaDescription;

  /// Meta keywords, when set.
  @override
  String? get metaKeywords;

  /// Number of variants, when reported.
  ///
  /// Nullable: under sparse fieldsets (`fields=…`) the server omits every
  /// non-requested attribute — verified live 2026-12-05, where
  /// `GET /products?fields=name` returned only `{id, name}`.
  @override
  int? get variantCount;

  /// Availability date, when set.
  @override
  String? get availableOn;

  /// Preorder shipping date, when set.
  @override
  String? get preorderShipsAt;

  /// Whether the product can currently be purchased, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  bool? get purchasable;

  /// Whether the product is a preorder, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  bool? get preorder;

  /// Whether the product is in stock, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  bool? get inStock;

  /// Whether the product can be backordered, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  bool? get backorderable;

  /// Whether the product is available, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  bool? get available;

  /// Plain-text description, when set.
  @override
  String? get description;

  /// Rendered HTML description, when set.
  @override
  String? get descriptionHtml;

  /// Default variant id, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  String? get defaultVariantId;

  /// Buy-box variant id, when set.
  @override
  String? get buyBoxVariantId;

  /// Thumbnail URL, when set.
  @override
  String? get thumbnailUrl;

  /// Merchant-defined tags, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  List<String>? get tags;

  /// Current price, when reported.
  ///
  /// Nullable under sparse fieldsets (see [variantCount]).
  @override
  Price? get price;

  /// Price before applying price lists, when reported by Spree.
  ///
  /// This is not the promotion compare-at price; use [Price.compareAtAmount].
  @override
  Price? get originalPrice;

  /// Owning seller id, when set.
  @override
  String? get sellerId;

  /// Expanded seller, when requested via `expand`.
  @override
  Seller? get seller;

  /// Primary media, when expanded.
  @override
  Media? get primaryMedia;

  /// All media, when expanded.
  @override
  List<Media>? get media;

  /// All variants, when expanded.
  @override
  List<Variant>? get variants;

  /// Expanded default variant, when requested via `expand`.
  @override
  Variant? get defaultVariant;

  /// Expanded option types, when requested via `expand`.
  @override
  List<OptionType>? get optionTypes;

  /// Expanded option values, when requested via `expand`.
  @override
  List<OptionValue>? get optionValues;

  /// Expanded categories, when requested via `expand`.
  @override
  List<Category>? get categories;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Lowest prior price, when reported.
  @override
  PriceHistory? get priorPrice;

  /// Whether the product has an effective compare-at price.
  bool get isOnSale => price?.compareAtAmountOrNull != null;

  /// Discount percentage based on the effective compare-at price.
  int? get discountPercent {
    final price = this.price;
    if (price == null) {
      return null;
    }
    final amountText = price.amount;
    final compareAtText = price.compareAtAmountOrNull;
    if (amountText == null || compareAtText == null) {
      return null;
    }
    final amount = _decimalParts(amountText);
    final compareAt = _decimalParts(compareAtText);
    if (amount == null || compareAt == null) {
      return null;
    }

    final scale = amount.$2 > compareAt.$2 ? amount.$2 : compareAt.$2;
    final amountValue = amount.$1 * BigInt.from(10).pow(scale - amount.$2);
    final compareAtValue =
        compareAt.$1 * BigInt.from(10).pow(scale - compareAt.$2);
    if (compareAtValue <= BigInt.zero || amountValue >= compareAtValue) {
      return null;
    }

    final numerator = (compareAtValue - amountValue) * BigInt.from(100);
    return ((numerator + compareAtValue ~/ BigInt.from(2)) ~/ compareAtValue)
        .toInt();
  }

  /// Expanded variants that have a price and are purchasable.
  List<Variant> get pricedVariants => (variants ?? const <Variant>[])
      .where((variant) => variant.price.amount != null && variant.purchasable)
      .toList();

  /// Preferred purchasable variant: buy-box first, then the first priced variant.
  ///
  /// The server may report a default variant that has no price. Callers should
  /// use this value when selecting a variant for cart mutations.
  Variant? get buyableVariant {
    final candidates = pricedVariants;
    if (candidates.isEmpty) {
      return null;
    }
    for (final variant in candidates) {
      if (variant.id == buyBoxVariantId) {
        return variant;
      }
    }
    return candidates.first;
  }

  /// Serializes this product back to its JSON shape.
}
