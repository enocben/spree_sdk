part of 'companies.dart';

/// Company nodes: read and rename.
class CompaniesResource {
  /// Creates a companies resource bound to [SpreeClient].
  const CompaniesResource(this._client);

  final SpreeClient _client;

  /// Fetches one company node by id.
  ///
  /// `GET /companies/{id}` (verified: SPEC path, SRC 1385).
  Future<Company> get(String id, {RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/companies/$id',
      options: options,
    );
    return Company.fromJson(json as Map<String, Object?>);
  }

  /// Updates a company node.
  ///
  /// `PATCH /companies/{id}` (verified: SPEC path, SRC 1388).
  Future<Company> update(
    String id,
    UpdateCompanyParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/companies/$id',
      body: params.toJson(),
      options: options,
    );
    return Company.fromJson(json as Map<String, Object?>);
  }
}
