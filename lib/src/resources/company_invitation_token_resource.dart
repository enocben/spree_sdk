part of 'companies.dart';

/// Invitation lookup and acceptance by plaintext email token.
///
/// The token is the credential: no JWT needed. Acceptance may register the
/// account (registration payload), or bind the invitation to the signed-in
/// customer when called authenticated.
class CompanyInvitationTokenResource {
  /// Creates an invitation-token resource bound to [SpreeClient].
  const CompanyInvitationTokenResource(this._client);

  final SpreeClient _client;

  /// Looks up an invitation by its email token, with company/store context.
  ///
  /// `GET /company_invitations/{token}` (verified: SPEC path, SRC 1502).
  Future<CompanyInvitationLookup> lookup(
    String token, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/company_invitations/$token',
      options: options,
    );
    return CompanyInvitationLookup.fromJson(json as Map<String, Object?>);
  }

  /// Accepts an invitation by token; returns the created membership.
  ///
  /// `POST /company_invitations/{token}/accept` (verified: SPEC path,
  /// SRC 1518). Defaults to `{}` upstream when no registration payload is
  /// given — mirrored here by sending an empty object when [params] is
  /// null.
  Future<CompanyMembership> accept(
    String token, {
    AcceptCompanyInvitationParams? params,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/company_invitations/$token/accept',
      body: params?.toJson() ?? <String, Object?>{},
      options: options,
    );
    return CompanyMembership.fromJson(json as Map<String, Object?>);
  }
}
