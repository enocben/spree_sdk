part of 'companies.dart';

/// Members of a company node (member removal excluded: no SPEC path).
class CompanyMembersResource {
  /// Creates a company-members resource bound to [SpreeClient].
  const CompanyMembersResource(this._client);

  final SpreeClient _client;

  /// Lists members of a company node.
  ///
  /// `GET /companies/{id}/members` (verified: SPEC path, SRC 1432).
  Future<PaginatedResponse<CompanyMembership>> list(
    String companyId, {
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<CompanyMembership>(
      'GET',
      '/companies/$companyId/members',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          CompanyMembership.fromJson(item as Map<String, Object?>),
    );
  }

  /// Invites a person by email.
  ///
  /// `POST /companies/{id}/members` (verified: SPEC path, SRC 1451).
  /// Even an existing customer joins only by accepting the emailed
  /// invitation, so this always returns the invitation.
  Future<CompanyInvitation> create(
    String companyId,
    AddCompanyMemberParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/companies/$companyId/members',
      body: params.toJson(),
      options: options,
    );
    return CompanyInvitation.fromJson(json as Map<String, Object?>);
  }
}
