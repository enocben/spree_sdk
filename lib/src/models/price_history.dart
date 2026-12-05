part of 'product.dart';

/// The lowest prior price of a variant (omnibus-style pricing history).
///
/// Source: `packages/sdk/src/types/generated/PriceHistory.ts`;
/// SPEC `store.yaml#/components/schemas/PriceHistory`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class PriceHistory with _$PriceHistory {
  const PriceHistory._();

  /// Creates a price-history entry.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory PriceHistory({
    required String id,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    String? amount,
    required String recordedAt,
  }) = _PriceHistory;

  /// Parses a price-history entry from its JSON shape.
  factory PriceHistory.fromJson(Map<String, Object?> json) =>
      _$PriceHistoryFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Pricing currency.
  @override
  CurrencyCode get currency;

  /// Amount as a decimal string, when reported.
  @override
  String? get amount;

  /// Recording timestamp, as reported by the API (kept as-is).
  @override
  String get recordedAt;

  /// Serializes this entry back to its JSON shape.
}
