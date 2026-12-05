part of 'taxons.dart';

/// Collection operations.
///
/// Upstream: `collections.list` (SRC 294), `collections.get` (SRC 306),
/// `collections.products.list` (SRC 324).
class CollectionsResource {
  /// Creates a collection resource bound to [SpreeClient].
  const CollectionsResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists collections (`GET /collections`).
  Future<PaginatedResponse<Collection>> list({
    int? page,
    int? limit,
    List<String>? expand,
    List<String>? fields,
    String? sort,
    Map<String, String>? filter,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Collection>(
      'GET',
      '/collections',
      list: ListQuery(
        page: page,
        limit: limit,
        expand: expand,
        fields: fields,
        sort: sort,
        filter: filter,
      ),
      options: options,
      fromJson: (Object? json) => Collection.fromJson(_asMap(json)),
    );
  }

  /// Fetches one collection by id or permalink
  /// (`GET /collections/{id}`).
  Future<Collection> get(
    String idOrPermalink, {
    List<String>? expand,
    List<String>? fields,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/collections/${Uri.encodeComponent(idOrPermalink)}',
      query: _sparseQuery(expand: expand, fields: fields),
      options: options,
    );
    return Collection.fromJson(_asMap(json));
  }

  /// Lists the products of a collection
  /// (`GET /collections/{id}/products`).
  Future<PaginatedResponse<Product>> products(
    String collectionId, {
    int? page,
    int? limit,
    List<String>? expand,
    List<String>? fields,
    String? sort,
    Map<String, String>? filter,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Product>(
      'GET',
      '/collections/${Uri.encodeComponent(collectionId)}/products',
      list: ListQuery(
        page: page,
        limit: limit,
        expand: expand,
        fields: fields,
        sort: sort,
        filter: filter,
      ),
      options: options,
      fromJson: (Object? json) => Product.fromJson(_asMap(json)),
    );
  }
}
