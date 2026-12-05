part of 'params_checkout.dart';

/// Parameters for `POST /carts/{id}/payments` (direct, non-session methods
/// such as check or cash on delivery).
///
/// Verified (contract §4, `SRC 747`): `CreatePaymentParams` carries
/// `payment_method_id` (see `.agents/skills/spree-payments/SKILL.md`).
/// Provider-specific fields remain available through [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class CreatePaymentParams with _$CreatePaymentParams {
  const CreatePaymentParams._();

  /// Creates direct-payment parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreatePaymentParams({
    @JsonKey(includeIfNull: false) String? paymentMethodId,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _CreatePaymentParams;

  /// Selected payment method, when reported as a payment-method id.
  @override
  String? get paymentMethodId;

  /// Server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$CreatePaymentParamsToJson(this as _CreatePaymentParams),
    ...extra,
  };
}
