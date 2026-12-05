part of 'params_orders.dart';

/// One item on a wishlist.
///
/// Source: `packages/sdk/src/types/generated/WishlistItem.ts`. The
/// expanded `variant`/`product` are kept raw (see library docs).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class WishlistItem with _$WishlistItem {
  const WishlistItem._();

  /// Creates a wishlist item.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WishlistItem({
    required String id,
    required String variantId,
    required String productId,
    required String wishlistId,
    required int quantity,
    Map<String, Object?>? variant,
    Map<String, Object?>? product,
  }) = _WishlistItem;

  /// Parses a wishlist item from its JSON shape.
  factory WishlistItem.fromJson(Map<String, Object?> json) =>
      _$WishlistItemFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Wishlisted variant id.
  @override
  String get variantId;

  /// Owning product id.
  @override
  String get productId;

  /// Owning wishlist id.
  @override
  String get wishlistId;

  /// Wanted quantity.
  @override
  int get quantity;

  /// Expanded variant, when side-loaded. Kept raw.
  @override
  Map<String, Object?>? get variant;

  /// Expanded product, when side-loaded. Kept raw.
  @override
  Map<String, Object?>? get product;

  /// Serializes this item back to its JSON shape.
}
