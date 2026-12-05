part of 'customer_payments.dart';

/// Downloads of the authenticated customer (list only).
class CustomerDigitalLinksResource {
  /// Creates a digital-links resource bound to [SpreeClient].
  const CustomerDigitalLinksResource(this._client);

  final SpreeClient _client;

  /// Lists downloads across completed orders, newest first.
  ///
  /// `GET /customers/me/digital_links` (verified: SPEC path, SRC 1225).
  /// Single-get is P2 (excluded): SPEC has only the collection path.
  Future<PaginatedResponse<DigitalLink>> list({
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<DigitalLink>(
      'GET',
      '/customers/me/digital_links',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          DigitalLink.fromJson(item as Map<String, Object?>),
    );
  }
}
