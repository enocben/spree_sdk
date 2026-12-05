part of 'companies.dart';

/// The signed-in buyer's company directory.
class AccountCompaniesResource {
  /// Creates an account-companies resource bound to [SpreeClient].
  const AccountCompaniesResource(this._client);

  final SpreeClient _client;

  /// Lists the buyer's memberships, each with its node and ancestor path.
  ///
  /// `GET /account/companies` (verified: SPEC path, SRC 1376). The
  /// envelope is `{data: [...]}` — a bare list, NOT the paginated
  /// `data`+`meta` wrapper (verified SRC comment).
  Future<List<AccountCompany>> list({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/account/companies',
      options: options,
    );
    final Map<String, Object?> envelope = json as Map<String, Object?>;
    final List<Object?> data = envelope['data'] as List<Object?>;
    return data
        .map((e) => AccountCompany.fromJson(e as Map<String, Object?>))
        .toList();
  }
}
