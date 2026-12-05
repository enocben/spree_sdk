part of 'cart.dart';

/// A payment on a cart or order.
///
/// Source: `packages/sdk/src/types/generated/Payment.ts`;
/// SPEC `store.yaml#/components/schemas/Payment`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Payment with _$Payment {
  const Payment._();

  /// Creates a payment.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Payment({
    required String id,
    required String paymentMethodId,
    String? responseCode,
    required String number,
    @JsonKey(unknownEnumValue: PaymentStatus.unknown)
    required PaymentStatus status,
    String? amount,
    @JsonKey(unknownEnumValue: PaymentSourceType.unknown)
    PaymentSourceType? sourceType,
    String? sourceId,
    Map<String, Object?>? source,
    required PaymentMethod paymentMethod,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Payment;

  /// Parses a payment from its JSON shape.
  factory Payment.fromJson(Map<String, Object?> json) =>
      _$PaymentFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning payment method id.
  @override
  String get paymentMethodId;

  /// Provider response code, when reported.
  @override
  String? get responseCode;

  /// Payment number.
  @override
  String get number;

  /// Payment status.
  @override
  PaymentStatus get status;

  /// Payment amount, decimal string, when reported.
  @override
  String? get amount;

  /// Polymorphic source kind, when reported.
  @override
  PaymentSourceType? get sourceType;

  /// Polymorphic source id, when reported.
  @override
  String? get sourceId;

  /// Polymorphic source payload (`credit_card` | `store_credit` |
  /// `payment_source`, per [sourceType]). Kept raw: no typed union exists
  /// upstream for the embedded shape (Limitation; narrow later if a
  /// serializer pins it down).
  @override
  Map<String, Object?>? get source;

  /// The payment method of this payment.
  @override
  PaymentMethod get paymentMethod;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this payment back to its JSON shape.
}
