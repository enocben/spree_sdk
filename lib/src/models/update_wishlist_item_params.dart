part of 'params_orders.dart';

/// Body for `PATCH /wishlists/{id}/items/{id}`.
///
/// Source: `packages/sdk/src/types/params/UpdateWishlistItemParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class UpdateWishlistItemParams with _$UpdateWishlistItemParams {
  const UpdateWishlistItemParams._();

  /// Creates wishlist item update params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateWishlistItemParams({
    @JsonKey(includeIfNull: false) String? variantId,
    @JsonKey(includeIfNull: false) int? quantity,
  }) = _UpdateWishlistItemParams;

  /// Moves the item to another variant, when set.
  @override
  String? get variantId;

  /// New quantity, when set.
  @override
  int? get quantity;

  /// Serializes these params to their JSON shape.
}
