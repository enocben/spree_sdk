part of 'product.dart';

/// A purchasable variant of a product.
///
/// Source: `packages/sdk/src/types/generated/Variant.ts`;
/// SPEC `store.yaml#/components/schemas/Variant`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Variant with _$Variant {
  const Variant._();

  /// Creates a variant.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Variant({
    required String id,
    required String productId,
    String? sku,
    required String optionsText,
    required bool trackInventory,
    required int mediaCount,
    String? preorderShipsAt,
    String? thumbnailUrl,
    required bool purchasable,
    required bool inStock,
    required bool backorderable,
    required bool preorder,
    double? weight,
    double? height,
    double? width,
    double? depth,
    @JsonKey(unknownEnumValue: WeightUnit.unknown)
    required WeightUnit weightUnit,
    @JsonKey(unknownEnumValue: DimensionUnit.unknown)
    required DimensionUnit dimensionsUnit,
    required int minimumOrderQuantity,
    required int orderMultiple,
    @JsonKey(unknownEnumValue: PurchaseUnit.unknown)
    required PurchaseUnit purchaseUnit,
    int? unitsPerCarton,
    required Price price,
    Price? originalPrice,
    String? sellerId,
    Seller? seller,
    Media? primaryMedia,
    @JsonKey(includeIfNull: false) List<Media>? media,
    required List<OptionValue> optionValues,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
    PriceHistory? priorPrice,
  }) = _Variant;

  /// Parses a variant from its JSON shape.
  factory Variant.fromJson(Map<String, Object?> json) =>
      _$VariantFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning product id.
  @override
  String get productId;

  /// Stock-keeping unit, when set.
  @override
  String? get sku;

  /// Human-readable option summary.
  @override
  String get optionsText;

  /// Whether inventory is tracked for this variant.
  @override
  bool get trackInventory;

  /// Number of attached media.
  @override
  int get mediaCount;

  /// Preorder shipping date, when set.
  @override
  String? get preorderShipsAt;

  /// Thumbnail URL, when set.
  @override
  String? get thumbnailUrl;

  /// Whether this variant can currently be purchased.
  @override
  bool get purchasable;

  /// Whether this variant is in stock.
  @override
  bool get inStock;

  /// Whether this variant can be backordered.
  @override
  bool get backorderable;

  /// Whether this variant is a preorder.
  @override
  bool get preorder;

  /// Weight, when set.
  @override
  double? get weight;

  /// Height, when set.
  @override
  double? get height;

  /// Width, when set.
  @override
  double? get width;

  /// Depth, when set.
  @override
  double? get depth;

  /// Unit of [weight].
  @override
  WeightUnit get weightUnit;

  /// Unit of [height]/[width]/[depth].
  @override
  DimensionUnit get dimensionsUnit;

  /// Minimum orderable quantity.
  @override
  int get minimumOrderQuantity;

  /// Quantity multiple orders must respect.
  @override
  int get orderMultiple;

  /// Purchase unit (`unit` or `carton`).
  @override
  PurchaseUnit get purchaseUnit;

  /// Units per carton, when set.
  @override
  int? get unitsPerCarton;

  /// Current price.
  @override
  Price get price;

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

  /// Option values identifying this variant.
  @override
  List<OptionValue> get optionValues;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Lowest prior price, when reported.
  @override
  PriceHistory? get priorPrice;

  /// Serializes this variant back to its JSON shape.
}
