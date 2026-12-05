part of 'cart.dart';

/// A store-credit record with decimal-string balances.
///
/// Source: `packages/sdk/src/types/generated/StoreCredit.ts`;
/// SPEC `store.yaml#/components/schemas/StoreCredit`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class StoreCredit with _$StoreCredit {
  const StoreCredit._();

  /// Creates a store-credit record.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory StoreCredit({
    required String id,
    String? amount,
    String? amountUsed,
    String? amountRemaining,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _StoreCredit;

  /// Parses a store-credit record from its JSON shape.
  factory StoreCredit.fromJson(Map<String, Object?> json) =>
      _$StoreCreditFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Original amount, decimal string, when reported.
  @override
  String? get amount;

  /// Used amount, decimal string, when reported.
  @override
  String? get amountUsed;

  /// Remaining amount, decimal string, when reported.
  @override
  String? get amountRemaining;

  /// Store-credit currency.
  @override
  CurrencyCode get currency;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this record back to its JSON shape.
}
