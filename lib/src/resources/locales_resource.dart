part of 'storefront_meta.dart';

/// Locale operations.
///
/// Upstream: `locales.list` (SRC 376).
class LocalesResource {
  /// Creates a locale resource bound to [SpreeClient].
  const LocalesResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Lists locales (`GET /locales`).
  Future<List<SpreeLocale>> list({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/locales',
      options: options,
    );
    return _dataList<SpreeLocale>(json, SpreeLocale.fromJson);
  }
}
