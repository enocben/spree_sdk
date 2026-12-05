part of 'cart.dart';

/// A payment method available on a cart.
///
/// Source: `packages/sdk/src/types/generated/PaymentMethod.ts`;
/// SPEC `store.yaml#/components/schemas/PaymentMethod`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class PaymentMethod with _$PaymentMethod {
  const PaymentMethod._();

  /// Creates a payment method.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory PaymentMethod({
    required String id,
    required String name,
    String? description,
    required String type,
    required bool sessionRequired,
    required bool sourceRequired,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _PaymentMethod;

  /// Parses a payment method from its JSON shape.
  factory PaymentMethod.fromJson(Map<String, Object?> json) =>
      _$PaymentMethodFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Method name.
  @override
  String get name;

  /// Method description, when set.
  @override
  String? get description;

  /// Method type. Built-ins: `check`, `store_credit`,
  /// `custom_payment_source_method`, `bogus` (test only); payment-provider
  /// gems register their own (e.g. `stripe`). Kept as an open string.
  @override
  String get type;

  /// Whether a payment session is required before paying.
  @override
  bool get sessionRequired;

  /// Whether a payment source is required before paying.
  @override
  bool get sourceRequired;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this method back to its JSON shape.
}
