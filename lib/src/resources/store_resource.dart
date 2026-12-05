part of 'storefront_meta.dart';

/// Store operations.
///
/// Upstream: `store.get` (SRC 398).
class StoreResource {
  /// Creates a store resource bound to [SpreeClient].
  const StoreResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Fetches the store settings (`GET /store`).
  Future<Store> get({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/store',
      options: options,
    );
    return Store.fromJson(_asMap(json));
  }
}
