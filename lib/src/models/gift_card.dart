part of 'cart.dart';

/// A gift card: code, status and decimal-string balances.
///
/// Source: `packages/sdk/src/types/generated/GiftCard.ts`;
/// SPEC `store.yaml#/components/schemas/GiftCard`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class GiftCard with _$GiftCard {
  const GiftCard._();

  /// Creates a gift card.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory GiftCard({
    required String id,
    required String code,
    @JsonKey(unknownEnumValue: GiftCardStatus.unknown)
    required GiftCardStatus status,
    @JsonKey(unknownEnumValue: CurrencyCode.unknown)
    required CurrencyCode currency,
    String? amount,
    String? amountUsed,
    String? amountAuthorized,
    String? amountRemaining,
    String? expiresAt,
    String? redeemedAt,
    required bool expired,
    required bool active,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _GiftCard;

  /// Parses a gift card from its JSON shape.
  factory GiftCard.fromJson(Map<String, Object?> json) =>
      _$GiftCardFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Redemption code.
  @override
  String get code;

  /// Lifecycle status.
  @override
  GiftCardStatus get status;

  /// Gift-card currency.
  @override
  CurrencyCode get currency;

  /// Original amount, decimal string, when reported.
  @override
  String? get amount;

  /// Used amount, decimal string, when reported.
  @override
  String? get amountUsed;

  /// Authorized amount, decimal string, when reported.
  @override
  String? get amountAuthorized;

  /// Remaining amount, decimal string, when reported.
  @override
  String? get amountRemaining;

  /// Expiry timestamp, when set.
  @override
  String? get expiresAt;

  /// Redemption timestamp, when set.
  @override
  String? get redeemedAt;

  /// Whether the card expired.
  @override
  bool get expired;

  /// Whether the card is active.
  @override
  bool get active;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this gift card back to its JSON shape.
}
