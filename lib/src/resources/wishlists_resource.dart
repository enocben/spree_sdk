part of 'wishlists.dart';

/// Wishlists of the authenticated customer.
class WishlistsResource {
  /// Creates a wishlists resource bound to [SpreeClient].
  const WishlistsResource(this._client);

  final SpreeClient _client;

  /// Lists wishlists.
  ///
  /// `GET /wishlists` (verified: SPEC path, SRC 1540).
  Future<PaginatedResponse<Wishlist>> list({
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Wishlist>(
      'GET',
      '/wishlists',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          Wishlist.fromJson(item as Map<String, Object?>),
    );
  }

  /// Fetches one wishlist by id.
  ///
  /// `GET /wishlists/{id}` (verified: SPEC path, SRC 1553).
  Future<Wishlist> get(
    String id, {
    List<String>? expand,
    List<String>? fields,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/wishlists/$id',
      query: ListQuery(expand: expand, fields: fields).toQueryParameters(),
      options: options,
    );
    return Wishlist.fromJson(json as Map<String, Object?>);
  }

  /// Creates a wishlist.
  ///
  /// `POST /wishlists` (verified: SPEC path, SRC 1562).
  Future<Wishlist> create(
    CreateWishlistParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/wishlists',
      body: params.toJson(),
      options: options,
    );
    return Wishlist.fromJson(json as Map<String, Object?>);
  }

  /// Updates a wishlist.
  ///
  /// `PATCH /wishlists/{id}` (verified: SPEC path, SRC 1575).
  Future<Wishlist> update(
    String id,
    UpdateWishlistParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/wishlists/$id',
      body: params.toJson(),
      options: options,
    );
    return Wishlist.fromJson(json as Map<String, Object?>);
  }

  /// Deletes a wishlist.
  ///
  /// `DELETE /wishlists/{id}` (verified: SPEC path, SRC 1584). Resolves on
  /// 2xx with no body.
  Future<void> delete(String id, {RequestOptions? options}) async {
    await _client.request('DELETE', '/wishlists/$id', options: options);
  }
}
