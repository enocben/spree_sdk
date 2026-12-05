part of 'customers.dart';

/// Authenticated customer profile (`/customers/me`) with the nested
/// address-book resource at [addresses] (mirrors the TS SDK
/// `customer.addresses.*` nesting).
///
/// ```dart
/// final customers = CustomerResource(client);
/// final Customer me = await customers.get(
///   options: RequestOptions(token: jwt),
/// );
/// ```
class CustomerResource {
  /// Creates a customer resource bound to [SpreeClient].
  const CustomerResource(this.client);

  /// The Store API client used for every operation.
  final SpreeClient client;

  /// Nested address-book operations.
  CustomerAddressesResource get addresses => CustomerAddressesResource(client);

  /// `GET /customers/me` → [Customer]. Auth: KEY+JWT.
  Future<Customer> get({RequestOptions? options}) async {
    final Object? json = await client.request(
      'GET',
      '/customers/me',
      options: options,
    );
    return Customer.fromJson(_asObject(json, 'customer.get'));
  }

  /// `PATCH /customers/me` → updated [Customer]. Auth: KEY+JWT.
  /// Throws [SpreeHttpError] on 422 validation failures.
  Future<Customer> update({
    required UpdateCustomerParams params,
    RequestOptions? options,
  }) async {
    final Object? json = await client.request(
      'PATCH',
      '/customers/me',
      body: params.toJson(),
      options: options,
    );
    return Customer.fromJson(_asObject(json, 'customer.update'));
  }
}
