part of 'params_checkout.dart';

/// Parameters for `PATCH /carts/{id}/items/{id}`.
///
/// Verified (contract §4, `SRC 648`): `UpdateLineItemParams` exists; the
/// quantity field is the documented update target. Any further fields travel
/// via [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class UpdateLineItemParams with _$UpdateLineItemParams {
  const UpdateLineItemParams._();

  /// Creates line-item update parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateLineItemParams({
    @JsonKey(includeIfNull: false) int? quantity,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _UpdateLineItemParams;

  /// New quantity, when set.
  @override
  int? get quantity;

  /// Additional server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$UpdateLineItemParamsToJson(this as _UpdateLineItemParams),
    ...extra,
  };
}
