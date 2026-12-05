part of 'storefront_meta.dart';

/// Market operations, including market countries.
///
/// Upstream: `markets.list` (SRC 478), `markets.get` (SRC 485),
/// `markets.resolve` (SRC 492), `markets.countries.list` (SRC 506),
/// `markets.countries.get` (SRC 519).
class MarketsResource {
  /// Creates a market resource bound to [SpreeClient].
  const MarketsResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists markets (`GET /markets`).
  Future<List<Market>> list({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/markets',
      options: options,
    );
    return _dataList<Market>(json, Market.fromJson);
  }

  /// Fetches one market (`GET /markets/{id}`).
  Future<Market> get(String id, {RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/markets/${Uri.encodeComponent(id)}',
      options: options,
    );
    return Market.fromJson(_asMap(json));
  }

  /// Resolves the market for a country (`GET /markets/resolve?country=…`).
  ///
  /// The `country` query parameter is verified (contract §3, SRC 492).
  Future<Market> resolve(String country, {RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/markets/resolve',
      query: <String, String>{'country': country},
      options: options,
    );
    return Market.fromJson(_asMap(json));
  }

  /// Lists the countries of a market (`GET /markets/{id}/countries`).
  Future<List<Country>> countries(
    String marketId, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/markets/${Uri.encodeComponent(marketId)}/countries',
      options: options,
    );
    return _dataList<Country>(json, Country.fromJson);
  }

  /// Fetches one market country (`GET /markets/{id}/countries/{id}`).
  Future<Country> country(
    String marketId,
    String id, {
    List<String>? expand,
    List<String>? fields,
    RequestOptions? options,
  }) async {
    final Map<String, String> query = <String, String>{};
    if (expand != null && expand.isNotEmpty) {
      query['expand'] = expand.join(',');
    }
    if (fields != null && fields.isNotEmpty) {
      query['fields'] = fields.join(',');
    }
    final Object? json = await _client.request(
      'GET',
      '/markets/${Uri.encodeComponent(marketId)}/countries/${Uri.encodeComponent(id)}',
      query: query,
      options: options,
    );
    return Country.fromJson(_asMap(json));
  }
}
