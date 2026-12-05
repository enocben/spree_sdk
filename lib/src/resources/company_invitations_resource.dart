part of 'companies.dart';

/// Pending invitations of a company node (company-scoped revoke only).
class CompanyInvitationsResource {
  /// Creates a company-invitations resource bound to [SpreeClient].
  const CompanyInvitationsResource(this._client);

  final SpreeClient _client;

  /// Lists pending invitations of a company node.
  ///
  /// `GET /companies/{id}/invitations` (verified: SPEC path, SRC 1467).
  Future<PaginatedResponse<CompanyInvitation>> list(
    String companyId, {
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<CompanyInvitation>(
      'GET',
      '/companies/$companyId/invitations',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          CompanyInvitation.fromJson(item as Map<String, Object?>),
    );
  }

  /// Revokes a pending invitation; its token then stops resolving.
  ///
  /// `DELETE /companies/{id}/invitations/{id}` (verified: SPEC path,
  /// SRC 1475). Resolves on 2xx with no body. The member-side revoke by
  /// prefixed id (`DELETE /company_invitations/{id}`) is P2 (excluded):
  /// no SPEC path.
  Future<void> delete(
    String companyId,
    String id, {
    RequestOptions? options,
  }) async {
    await _client.request(
      'DELETE',
      '/companies/$companyId/invitations/$id',
      options: options,
    );
  }
}
