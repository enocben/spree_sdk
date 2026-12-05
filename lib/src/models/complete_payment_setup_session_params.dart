part of 'params_orders.dart';

/// Body for `PATCH /customers/me/payment_setup_sessions/{id}/complete`.
///
/// Source: `packages/sdk/src/types/params/CompletePaymentSetupSessionParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompletePaymentSetupSessionParams
    with _$CompletePaymentSetupSessionParams {
  const CompletePaymentSetupSessionParams._();

  /// Creates payment setup session completion params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CompletePaymentSetupSessionParams({
    @JsonKey(includeIfNull: false) Map<String, Object?>? externalData,
  }) = _CompletePaymentSetupSessionParams;

  /// Provider-specific completion data, when set.
  @override
  Map<String, Object?>? get externalData;
}
