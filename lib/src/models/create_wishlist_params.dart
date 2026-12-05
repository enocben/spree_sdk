part of 'params_orders.dart';

/// Body for `POST /wishlists`.
///
/// Source: `packages/sdk/src/types/params/CreateWishlistParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreateWishlistParams with _$CreateWishlistParams {
  const CreateWishlistParams._();

  /// Creates wishlist params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateWishlistParams({
    @JsonKey(includeIfNull: false) required String name,
    @JsonKey(includeIfNull: false) bool? isPrivate,
    @JsonKey(includeIfNull: false) bool? isDefault,
  }) = _CreateWishlistParams;

  /// Wishlist name.
  @override
  String get name;

  /// Whether the wishlist is private, when set.
  @override
  bool? get isPrivate;

  /// Whether this becomes the default wishlist, when set.
  @override
  bool? get isDefault;

  /// Serializes these params to their JSON shape.
}
