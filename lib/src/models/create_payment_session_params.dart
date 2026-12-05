part of 'params_checkout.dart';

/// Parameters for `POST /carts/{id}/payment_sessions`.
///
/// Verified (contract §4, `SRC 764`): `CreatePaymentSessionParams` carries
/// `payment_method_id` (see `.agents/skills/spree-payments/SKILL.md`).
/// Provider-specific fields remain available through [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class CreatePaymentSessionParams with _$CreatePaymentSessionParams {
  const CreatePaymentSessionParams._();

  /// Creates payment-session creation parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreatePaymentSessionParams({
    @JsonKey(includeIfNull: false) String? paymentMethodId,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _CreatePaymentSessionParams;

  /// Selected payment method.
  @override
  String? get paymentMethodId;

  /// Server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$CreatePaymentSessionParamsToJson(this as _CreatePaymentSessionParams),
    ...extra,
  };
}
