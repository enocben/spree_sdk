part of 'params_orders.dart';

/// A payment setup session (save-method flow).
///
/// Source: `packages/sdk/src/types/generated/PaymentSetupSession.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class PaymentSetupSession with _$PaymentSetupSession {
  const PaymentSetupSession._();

  /// Creates a payment setup session.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory PaymentSetupSession({
    required String id,
    @JsonKey(unknownEnumValue: PaymentSetupSessionStatus.unknown)
    required PaymentSetupSessionStatus status,
    String? externalId,
    String? externalClientSecret,
    required Map<String, Object?> externalData,
    String? paymentMethodId,
    String? paymentSourceId,
    String? paymentSourceType,
    String? customerId,
    required PaymentMethod paymentMethod,
  }) = _PaymentSetupSession;

  /// Parses a payment setup session from its JSON shape.
  factory PaymentSetupSession.fromJson(Map<String, Object?> json) =>
      _$PaymentSetupSessionFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Session status.
  @override
  PaymentSetupSessionStatus get status;

  /// Gateway-side id, when reported.
  @override
  String? get externalId;

  /// Gateway client secret, when reported.
  @override
  String? get externalClientSecret;

  /// Provider-specific data passed to the gateway.
  @override
  Map<String, Object?> get externalData;

  /// Payment method id, when reported.
  @override
  String? get paymentMethodId;

  /// Saved source id, when reported.
  @override
  String? get paymentSourceId;

  /// Saved source type, when reported.
  @override
  String? get paymentSourceType;

  /// Owning customer id, when reported.
  @override
  String? get customerId;

  /// The payment method the setup runs against.
  @override
  PaymentMethod get paymentMethod;

  /// Serializes this session back to its JSON shape.
}
