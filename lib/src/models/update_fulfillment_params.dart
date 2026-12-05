part of 'params_checkout.dart';

/// Parameters for `PATCH /carts/{id}/fulfillments/{id}`.
///
/// Verified (contract §4, `SRC 727`): `UpdateFulfillmentParams` exists and
/// selects the delivery rate with `selected_delivery_rate_id` (see
/// `.agents/skills/spree-api-v3/SKILL.md`). Other fields remain available
/// through [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class UpdateFulfillmentParams with _$UpdateFulfillmentParams {
  const UpdateFulfillmentParams._();

  /// Creates fulfillment-update parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateFulfillmentParams({
    @JsonKey(includeIfNull: false) String? selectedDeliveryRateId,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _UpdateFulfillmentParams;

  /// Delivery rate selected for the fulfillment.
  @override
  String? get selectedDeliveryRateId;

  /// Server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$UpdateFulfillmentParamsToJson(this as _UpdateFulfillmentParams),
    ...extra,
  };
}
