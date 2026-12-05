part of 'companies.dart';

/// Addresses of a company node.
class CompanyAddressesResource {
  /// Creates a company-addresses resource bound to [SpreeClient].
  const CompanyAddressesResource(this._client);

  final SpreeClient _client;

  /// Lists addresses of a company node.
  ///
  /// `GET /companies/{id}/addresses` (verified: SPEC path, SRC 1396).
  Future<PaginatedResponse<Address>> list(
    String companyId, {
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<Address>(
      'GET',
      '/companies/$companyId/addresses',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          Address.fromJson(item as Map<String, Object?>),
    );
  }

  /// Creates an address on a company node.
  ///
  /// `POST /companies/{id}/addresses` (verified: SPEC path, SRC 1406).
  Future<Address> create(
    String companyId,
    CompanyAddressCreateParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/companies/$companyId/addresses',
      body: params.toJson(),
      options: options,
    );
    return Address.fromJson(json as Map<String, Object?>);
  }

  /// Updates an address on a company node.
  ///
  /// `PATCH /companies/{id}/addresses/{id}` (verified: SPEC path,
  /// SRC 1417).
  Future<Address> update(
    String companyId,
    String id,
    CompanyAddressUpdateParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/companies/$companyId/addresses/$id',
      body: params.toJson(),
      options: options,
    );
    return Address.fromJson(json as Map<String, Object?>);
  }

  /// Deletes an address on a company node.
  ///
  /// `DELETE /companies/{id}/addresses/{id}` (verified: SPEC path,
  /// SRC 1423). Resolves on 2xx with no body.
  Future<void> delete(
    String companyId,
    String id, {
    RequestOptions? options,
  }) async {
    await _client.request(
      'DELETE',
      '/companies/$companyId/addresses/$id',
      options: options,
    );
  }
}
