part of 'params_checkout.dart';

/// Parameters for `PATCH /carts/{id}/payment_sessions/{id}`.
///
/// Verified (contract §4, `SRC 791`): `UpdatePaymentSessionParams` exists.
/// No body field is pinned by the research pass — verbatim [extra]
/// passthrough.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class UpdatePaymentSessionParams with _$UpdatePaymentSessionParams {
  const UpdatePaymentSessionParams._();

  /// Creates payment-session update parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdatePaymentSessionParams({
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _UpdatePaymentSessionParams;

  /// Server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$UpdatePaymentSessionParamsToJson(this as _UpdatePaymentSessionParams),
    ...extra,
  };
}
