part of 'cart.dart';

/// One tax line: a single applied tax.
///
/// Source: `packages/sdk/src/types/generated/TaxLine.ts`;
/// SPEC `store.yaml#/components/schemas/TaxLine`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class TaxLine with _$TaxLine {
  const TaxLine._();

  /// Creates a tax line.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory TaxLine({
    required String id,
    required String label,
    required bool included,
    required bool credit,
    String? rate,
    String? taxRateId,
    String? lineItemId,
    String? fulfillmentId,
    String? feeId,
    String? returnLineItemId,
    String? claimLineItemId,
    String? exchangeLineItemId,
    String? amount,
  }) = _TaxLine;

  /// Parses a tax line from its JSON shape.
  factory TaxLine.fromJson(Map<String, Object?> json) =>
      _$TaxLineFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Tax label.
  @override
  String get label;

  /// Whether the tax is included in prices (vs added on top).
  @override
  bool get included;

  /// Whether this line is a credit.
  @override
  bool get credit;

  /// Tax rate, decimal string, when reported.
  @override
  String? get rate;

  /// Owning tax rate id, when reported.
  @override
  String? get taxRateId;

  /// Owning line item id, when set.
  @override
  String? get lineItemId;

  /// Owning fulfillment id, when set.
  @override
  String? get fulfillmentId;

  /// Owning fee id, when set.
  @override
  String? get feeId;

  /// Owning return line item id, when set.
  @override
  String? get returnLineItemId;

  /// Owning claim line item id, when set.
  @override
  String? get claimLineItemId;

  /// Owning exchange line item id, when set.
  @override
  String? get exchangeLineItemId;

  /// Tax amount, decimal string, when reported.
  @override
  String? get amount;

  /// Serializes this tax line back to its JSON shape.
}
