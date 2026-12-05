part of 'wishlists.dart';

/// Items on one wishlist.
class WishlistItemsResource {
  /// Creates a wishlist-items resource bound to [SpreeClient].
  const WishlistItemsResource(this._client);

  final SpreeClient _client;

  /// Adds an item to a wishlist.
  ///
  /// `POST /wishlists/{id}/items` (verified: SPEC path, SRC 1598).
  Future<WishlistItem> create(
    String wishlistId,
    CreateWishlistItemParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/wishlists/$wishlistId/items',
      body: params.toJson(),
      options: options,
    );
    return WishlistItem.fromJson(json as Map<String, Object?>);
  }

  /// Updates a wishlist item.
  ///
  /// `PATCH /wishlists/{id}/items/{id}` (verified: SPEC path, SRC 1612).
  Future<WishlistItem> update(
    String wishlistId,
    String itemId,
    UpdateWishlistItemParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/wishlists/$wishlistId/items/$itemId',
      body: params.toJson(),
      options: options,
    );
    return WishlistItem.fromJson(json as Map<String, Object?>);
  }

  /// Removes an item from a wishlist.
  ///
  /// `DELETE /wishlists/{id}/items/{id}` (verified: SPEC path, SRC 1621).
  /// Resolves on 2xx with no body.
  Future<void> delete(
    String wishlistId,
    String itemId, {
    RequestOptions? options,
  }) async {
    await _client.request(
      'DELETE',
      '/wishlists/$wishlistId/items/$itemId',
      options: options,
    );
  }
}
