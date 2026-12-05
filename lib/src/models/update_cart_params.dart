part of 'params_checkout.dart';

/// Parameters for `PATCH /carts/{id}`.
///
/// Verified (contract §4, `SRC 560`): `UpdateCartParams` exists and carries
/// at least the customer `email`. Address payloads and any further fields
/// are not pinned by the research pass — pass them via [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class UpdateCartParams with _$UpdateCartParams {
  const UpdateCartParams._();

  /// Creates cart-update parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateCartParams({
    @JsonKey(includeIfNull: false) String? email,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _UpdateCartParams;

  /// Customer email for the cart, when set.
  @override
  String? get email;

  /// Additional server fields, forwarded verbatim (see file docs).
  @override
  Map<String, Object?> get extra;

  /// Serializes these parameters to the request body.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$UpdateCartParamsToJson(this as _UpdateCartParams),
    ...extra,
  };
}
