part of 'customers.dart';

/// Address-book CRUD (`/customers/me/addresses`). Auth: KEY+JWT on every
/// operation.
class CustomerAddressesResource {
  /// Creates an address-book resource bound to [SpreeClient].
  const CustomerAddressesResource(this.client);

  /// The Store API client used for every operation.
  final SpreeClient client;

  /// `GET /customers/me/addresses` → paged [Address] entries.
  Future<PaginatedResponse<Address>> list({
    ListQuery? list,
    Map<String, String>? query,
    RequestOptions? options,
  }) async {
    final Map<String, String> merged = <String, String>{
      ...?list?.toQueryParameters(),
      ...?query,
    };
    return client.requestPaginated<Address>(
      'GET',
      '/customers/me/addresses',
      query: merged,
      options: options,
      fromJson: (Object? item) =>
          Address.fromJson(_asObject(item, 'addresses.list')),
    );
  }

  /// `GET /customers/me/addresses/{id}` → single [Address].
  Future<Address> get(String id, {RequestOptions? options}) async {
    final Object? json = await client.request(
      'GET',
      '/customers/me/addresses/$id',
      options: options,
    );
    return Address.fromJson(_asObject(json, 'addresses.get'));
  }

  /// `POST /customers/me/addresses` → created [Address].
  /// Throws [SpreeHttpError] on 422 validation failures.
  Future<Address> create({
    required AddressParams params,
    RequestOptions? options,
  }) async {
    final Object? json = await client.request(
      'POST',
      '/customers/me/addresses',
      body: params.toJson(),
      options: options,
    );
    return Address.fromJson(_asObject(json, 'addresses.create'));
  }

  /// `PATCH /customers/me/addresses/{id}` → updated [Address].
  /// Throws [SpreeHttpError] on 422 validation failures.
  Future<Address> update(
    String id, {
    required AddressParams params,
    RequestOptions? options,
  }) async {
    final Object? json = await client.request(
      'PATCH',
      '/customers/me/addresses/$id',
      body: params.toJson(),
      options: options,
    );
    return Address.fromJson(_asObject(json, 'addresses.update'));
  }

  /// `DELETE /customers/me/addresses/{id}` → `void`.
  Future<void> delete(String id, {RequestOptions? options}) async {
    await client.request(
      'DELETE',
      '/customers/me/addresses/$id',
      options: options,
    );
  }
}
