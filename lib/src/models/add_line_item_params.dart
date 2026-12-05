part of 'params_checkout.dart';

/// Parameters for `POST /carts/{id}/items`.
///
/// Verified (contract §4, `SRC 632`): `AddLineItemParams` carries
/// `variant_id` and `quantity`; further fields are unknown — pass them via
/// [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class AddLineItemParams with _$AddLineItemParams {
  const AddLineItemParams._();

  /// Creates line-item creation parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory AddLineItemParams({
    @JsonKey(includeIfNull: false) required String variantId,
    @JsonKey(includeIfNull: false) required int quantity,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _AddLineItemParams;

  /// Variant to add to the cart.
  @override
  String get variantId;

  /// Quantity to add.
  @override
  int get quantity;

  /// Additional server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$AddLineItemParamsToJson(this as _AddLineItemParams),
    ...extra,
  };
}
