part of 'storefront_meta.dart';

/// Country operations.
///
/// Upstream: `countries.list` (SRC 345), `countries.get` (SRC 353).
class CountriesResource {
  /// Creates a country resource bound to [SpreeClient].
  const CountriesResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists countries (`GET /countries`).
  Future<List<Country>> list({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/countries',
      options: options,
    );
    return _dataList<Country>(json, Country.fromJson);
  }

  /// Fetches one country by ISO code (`GET /countries/{iso}`).
  Future<Country> get(
    String iso, {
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
      '/countries/${Uri.encodeComponent(iso)}',
      query: query,
      options: options,
    );
    return Country.fromJson(_asMap(json));
  }
}
