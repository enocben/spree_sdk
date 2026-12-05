part of 'params_orders.dart';

/// Body for `POST /customers/me/payment_setup_sessions`.
///
/// Source: `packages/sdk/src/types/params/CreatePaymentSetupSessionParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreatePaymentSetupSessionParams
    with _$CreatePaymentSetupSessionParams {
  const CreatePaymentSetupSessionParams._();

  /// Creates payment setup session params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreatePaymentSetupSessionParams({
    @JsonKey(includeIfNull: false) required String paymentMethodId,
    @JsonKey(includeIfNull: false) Map<String, Object?>? externalData,
  }) = _CreatePaymentSetupSessionParams;

  /// Payment method id the setup runs against.
  @override
  String get paymentMethodId;

  /// Provider-specific data passed to the gateway, when set.
  @override
  Map<String, Object?>? get externalData;
}
