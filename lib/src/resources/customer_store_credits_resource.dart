part of 'customer_payments.dart';

/// Store credits of the authenticated customer (list only).
class CustomerStoreCreditsResource {
  /// Creates a store-credits resource bound to [SpreeClient].
  const CustomerStoreCreditsResource(this._client);

  final SpreeClient _client;

  /// Lists store credits, filtered by current store and currency.
  ///
  /// `GET /customers/me/store_credits` (verified: SPEC path, SRC 1199).
  /// Single-get is P2 (excluded): no SPEC item path.
  Future<PaginatedResponse<StoreCredit>> list({
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<StoreCredit>(
      'GET',
      '/customers/me/store_credits',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          StoreCredit.fromJson(item as Map<String, Object?>),
    );
  }
}
