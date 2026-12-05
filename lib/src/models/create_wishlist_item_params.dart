part of 'params_orders.dart';

/// Body for `POST /wishlists/{id}/items`.
///
/// Source: `packages/sdk/src/types/params/CreateWishlistItemParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreateWishlistItemParams with _$CreateWishlistItemParams {
  const CreateWishlistItemParams._();

  /// Creates wishlist item params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateWishlistItemParams({
    @JsonKey(includeIfNull: false) required String variantId,
    @JsonKey(includeIfNull: false) int? quantity,
  }) = _CreateWishlistItemParams;

  /// Wishlisted variant id.
  @override
  String get variantId;

  /// Wanted quantity, when set.
  @override
  int? get quantity;

  /// Serializes these params to their JSON shape.
}
