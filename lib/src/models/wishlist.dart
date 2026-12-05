part of 'params_orders.dart';

/// A customer wishlist.
///
/// Source: `packages/sdk/src/types/generated/Wishlist.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Wishlist with _$Wishlist {
  const Wishlist._();

  /// Creates a wishlist.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Wishlist({
    required String id,
    required String name,
    required String token,
    required bool isDefault,
    required bool isPrivate,
    List<WishlistItem>? items,
  }) = _Wishlist;

  /// Parses a wishlist from its JSON shape.
  factory Wishlist.fromJson(Map<String, Object?> json) =>
      _$WishlistFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Wishlist name.
  @override
  String get name;

  /// Sharing token.
  @override
  String get token;

  /// Whether this is the default wishlist.
  @override
  bool get isDefault;

  /// Whether this wishlist is private.
  @override
  bool get isPrivate;

  /// Items, when side-loaded.
  @override
  List<WishlistItem>? get items;

  /// Serializes this wishlist back to its JSON shape.
}
