part of 'storefront_meta.dart';

/// Policy operations.
///
/// Upstream: `policies.list` (SRC 459), `policies.get` (SRC 466).
class PoliciesResource {
  /// Creates a policy resource bound to [SpreeClient].
  const PoliciesResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists policies (`GET /policies`).
  Future<List<Policy>> list({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/policies',
      options: options,
    );
    return _dataList<Policy>(json, Policy.fromJson);
  }

  /// Fetches one policy (`GET /policies/{id}`).
  Future<Policy> get(String id, {RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/policies/${Uri.encodeComponent(id)}',
      options: options,
    );
    return Policy.fromJson(_asMap(json));
  }
}
