part of 'product.dart';

/// A price in a currency: decimal-string amounts.
///
/// Source: `packages/sdk/src/types/generated/Price.ts`;
/// SPEC `store.yaml#/components/schemas/Price`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Price with _$Price {
  const Price._();

  /// Creates a price.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Price({
    String? id,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown) CurrencyCode? currency,
    String? amount,
    String? displayAmount,
    String? compareAtAmount,
    String? displayCompareAtAmount,
    String? priceListId,
  }) = _Price;

  /// Parses a price from its JSON shape.
  factory Price.fromJson(Map<String, Object?> json) => _$PriceFromJson(json);

  /// Unique identifier.
  ///
  /// Nullable: the live Store API may send `null` for prices embedded in
  /// variants (`GET /products/{id}?expand=variants`, verified live
  /// 2026-12-05), although `Price.ts` and `store.yaml` declare it required.
  @override
  String? get id;

  /// Pricing currency, when reported.
  @override
  CurrencyCode? get currency;

  /// Amount as a decimal string (never a number), when reported.
  @override
  String? get amount;

  /// Server-formatted amount for the active locale and market.
  @override
  String? get displayAmount;

  /// Compare-at amount as a decimal string, when reported.
  @override
  String? get compareAtAmount;

  /// Server-formatted compare-at amount.
  @override
  String? get displayCompareAtAmount;

  /// Compare-at amount, or null when there is no effective promotion.
  ///
  /// Spree reports a zero value when no compare-at price is set.
  String? get compareAtAmountOrNull {
    final value = compareAtAmount;
    if (value == null ||
        value.isEmpty ||
        _decimalParts(value)?.$1 == BigInt.zero) {
      return null;
    }
    return value;
  }

  /// Owning price list, when reported.
  @override
  String? get priceListId;

  /// Serializes this price back to its JSON shape.
}
