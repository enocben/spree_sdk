part of 'cart.dart';

/// One line item of a cart or order.
///
/// Source: `packages/sdk/src/types/generated/LineItem.ts`;
/// SPEC `store.yaml#/components/schemas/LineItem`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class LineItem with _$LineItem {
  const LineItem._();

  /// Creates a line item.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory LineItem({
    required String id,
    required String variantId,
    String? sellerId,
    required bool preorder,
    String? preorderShipsAt,
    required int quantity,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    required String name,
    required String slug,
    required String optionsText,
    String? price,
    String? displayPrice,
    String? total,
    String? displayTotal,
    String? adjustmentTotal,
    String? additionalTaxTotal,
    String? includedTaxTotal,
    String? discountTotal,
    String? preTaxAmount,
    String? discountedAmount,
    String? compareAtAmount,
    String? displayCompareAtAmount,
    String? thumbnailUrl,
    Seller? seller,
    required List<OptionValue> optionValues,
    @JsonKey(includeIfNull: false) List<DigitalLink>? digitalLinks,
    @JsonKey(includeIfNull: false) List<TaxLine>? taxLines,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _LineItem;

  /// Parses a line item from its JSON shape.
  factory LineItem.fromJson(Map<String, Object?> json) =>
      _$LineItemFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Bought variant id.
  @override
  String get variantId;

  /// Owning seller id, when set.
  @override
  String? get sellerId;

  /// Whether the line is a preorder.
  @override
  bool get preorder;

  /// Preorder shipping date, when set.
  @override
  String? get preorderShipsAt;

  /// Quantity.
  @override
  int get quantity;

  /// Pricing currency.
  @override
  CurrencyCode get currency;

  /// Variant/product name snapshot.
  @override
  String get name;

  /// Variant/product slug snapshot.
  @override
  String get slug;

  /// Human-readable option summary.
  @override
  String get optionsText;

  /// Price of one unit, decimal string, when reported.
  @override
  String? get price;

  /// Line total (price × quantity, with discounts, fees and added tax),
  /// decimal string, when reported.
  @override
  String? get total;

  /// Discounts, fees and added tax together, decimal string, when reported.
  @override
  String? get adjustmentTotal;

  /// Tax added on top of the price, decimal string, when reported.
  @override
  String? get additionalTaxTotal;

  /// Tax already included in the price, decimal string, when reported.
  @override
  String? get includedTaxTotal;

  /// Promotion discounts on this line (negative), decimal string.
  @override
  String? get discountTotal;

  /// Line total after discounts, without tax, decimal string.
  @override
  String? get preTaxAmount;

  /// Price × quantity after discounts, decimal string.
  @override
  String? get discountedAmount;

  /// Compare-at price × quantity, decimal string, when the variant has one.
  @override
  String? get compareAtAmount;

  /// Thumbnail URL, when set.
  @override
  String? get thumbnailUrl;

  /// Expanded seller, when requested via `expand`.
  @override
  Seller? get seller;

  /// Option values identifying the bought variant.
  @override
  List<OptionValue> get optionValues;

  /// Digital links of this line, when expanded.
  @override
  List<DigitalLink>? get digitalLinks;

  /// Tax lines of this line, when present.
  @override
  List<TaxLine>? get taxLines;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this line item back to its JSON shape.
}
