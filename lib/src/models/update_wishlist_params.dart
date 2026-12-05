part of 'params_orders.dart';

/// Body for `PATCH /wishlists/{id}`.
///
/// Source: `packages/sdk/src/types/params/UpdateWishlistParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class UpdateWishlistParams with _$UpdateWishlistParams {
  const UpdateWishlistParams._();

  /// Creates wishlist update params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateWishlistParams({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) bool? isPrivate,
    @JsonKey(includeIfNull: false) bool? isDefault,
  }) = _UpdateWishlistParams;

  /// New name, when set.
  @override
  String? get name;

  /// New privacy flag, when set.
  @override
  bool? get isPrivate;

  /// New default flag, when set.
  @override
  bool? get isDefault;

  /// Serializes these params to their JSON shape.
}
