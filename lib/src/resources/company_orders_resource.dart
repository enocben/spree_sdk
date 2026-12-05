part of 'companies.dart';

/// Completed purchases across a company node's subtree.
class CompanyOrdersResource {
  /// Creates a company-orders resource bound to [SpreeClient].
  const CompanyOrdersResource(this._client);

  final SpreeClient _client;

  /// Lists company orders.
  ///
  /// `GET /companies/{id}/orders` (verified: SPEC path, SRC 1485).
  Future<PaginatedResponse<Order>> list(
    String companyId, {
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Order>(
      'GET',
      '/companies/$companyId/orders',
      list: query,
      options: options,
      fromJson: (Object? item) => Order.fromJson(item as Map<String, Object?>),
    );
  }
}
