part of 'params_checkout.dart';

/// Parameters for `PATCH /carts/{id}/payment_sessions/{id}/complete`.
///
/// Verified (contract §4, `SRC 807`): `CompletePaymentSessionParams?`
/// exists and is optional (the call may carry no body). A provider result is
/// carried in `session_result`; other fields remain available through [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class CompletePaymentSessionParams
    with _$CompletePaymentSessionParams {
  const CompletePaymentSessionParams._();

  /// Creates payment-session completion parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CompletePaymentSessionParams({
    @JsonKey(includeIfNull: false) String? sessionResult,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _CompletePaymentSessionParams;

  /// Result returned by the payment provider.
  @override
  String? get sessionResult;

  /// Server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$CompletePaymentSessionParamsToJson(
      this as _CompletePaymentSessionParams,
    ),
    ...extra,
  };
}
