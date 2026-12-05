part of 'taxons.dart';

/// Category operations.
///
/// Upstream: `categories.list` (SRC 228), `categories.get` (SRC 240).
///
/// A nested `categories/{id}/products` operation is not exposed because the
/// tested server paths return 404. Filter products with the Store API Ransack
/// parameters instead, or list products with expanded categories and filter
/// locally until a verified nested endpoint contract is available.
class CategoriesResource {
  /// Creates a category resource bound to [SpreeClient].
  const CategoriesResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists categories (`GET /categories`).
  Future<PaginatedResponse<Category>> list({
    int? page,
    int? limit,
    List<String>? expand,
    List<String>? fields,
    String? sort,
    Map<String, String>? filter,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Category>(
      'GET',
      '/categories',
      list: ListQuery(
        page: page,
        limit: limit,
        expand: expand,
        fields: fields,
        sort: sort,
        filter: filter,
      ),
      options: options,
      fromJson: (Object? json) => Category.fromJson(_asMap(json)),
    );
  }

  /// Fetches one category by id or permalink (`GET /categories/{id}`).
  Future<Category> get(
    String idOrPermalink, {
    List<String>? expand,
    List<String>? fields,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/categories/${Uri.encodeComponent(idOrPermalink)}',
      query: _sparseQuery(expand: expand, fields: fields),
      options: options,
    );
    return Category.fromJson(_asMap(json));
  }
}
