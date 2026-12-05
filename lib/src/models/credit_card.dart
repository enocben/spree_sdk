part of 'params_orders.dart';

/// A saved credit card of the customer.
///
/// Source: `packages/sdk/src/types/generated/CreditCard.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreditCard with _$CreditCard {
  const CreditCard._();

  /// Creates a saved credit card.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CreditCard({
    required String id,
    required String brand,
    required String last4,
    required int month,
    required int year,
    String? name,
    @JsonKey(name: 'default') required bool isDefault,
    String? gatewayPaymentProfileId,
    String? paymentMethodId,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _CreditCard;

  /// Parses a saved credit card from its JSON shape.
  factory CreditCard.fromJson(Map<String, Object?> json) =>
      _$CreditCardFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Card brand (for example `visa`).
  @override
  String get brand;

  /// Last four digits.
  @override
  String get last4;

  /// Expiry month.
  @override
  int get month;

  /// Expiry year.
  @override
  int get year;

  /// Cardholder name, when set.
  @override
  String? get name;

  /// Whether this is the default card.
  @override
  bool get isDefault;

  /// Gateway profile id, when reported.
  @override
  String? get gatewayPaymentProfileId;

  /// The payment method the card was saved with; a card is offered only
  /// for it. Null when reported as such.
  @override
  String? get paymentMethodId;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this card back to its JSON shape.
}
