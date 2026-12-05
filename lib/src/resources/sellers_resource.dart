part of 'taxons.dart';

/// Seller operations.
///
/// Upstream: `sellers.list` (SRC 269), `sellers.get` (SRC 279).
class SellersResource {
  /// Creates a seller resource bound to [SpreeClient].
  const SellersResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists sellers (`GET /sellers`).
  Future<PaginatedResponse<Seller>> list({
    int? page,
    int? limit,
    List<String>? expand,
    List<String>? fields,
    String? sort,
    Map<String, String>? filter,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Seller>(
      'GET',
      '/sellers',
      list: ListQuery(
        page: page,
        limit: limit,
        expand: expand,
        fields: fields,
        sort: sort,
        filter: filter,
      ),
      options: options,
      fromJson: (Object? json) => Seller.fromJson(_asMap(json)),
    );
  }

  /// Fetches one seller by id or slug (`GET /sellers/{id}`).
  Future<Seller> get(
    String idOrSlug, {
    List<String>? expand,
    List<String>? fields,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/sellers/${Uri.encodeComponent(idOrSlug)}',
      query: _sparseQuery(expand: expand, fields: fields),
      options: options,
    );
    return Seller.fromJson(_asMap(json));
  }
}
