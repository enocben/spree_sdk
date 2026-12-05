part of 'storefront_meta.dart';

/// Currency operations.
///
/// Upstream: `currencies.list` (SRC 368).
class CurrenciesResource {
  /// Creates a currency resource bound to [SpreeClient].
  const CurrenciesResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists currencies (`GET /currencies`).
  Future<List<Currency>> list({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/currencies',
      options: options,
    );
    return _dataList<Currency>(json, Currency.fromJson);
  }
}
