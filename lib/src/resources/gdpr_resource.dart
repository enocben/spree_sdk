part of 'gdpr.dart';

/// GDPR data-request operations: the authenticated `/customers/me`
/// collection plus the token-based (credential-less) endpoints.
///
/// ```dart
/// final gdpr = GdprResource(client);
/// final DataRequest req = await gdpr.create(
///   params: CreateDataRequestParams(type: 'export'),
///   options: RequestOptions(token: jwt),
/// );
/// // ... user clicks the email link (user gesture only) ...
/// await gdpr.confirm(tokenFromLink);
/// ```
class GdprResource {
  /// Creates a GDPR resource bound to [SpreeClient].
  const GdprResource(this.client);

  /// The Store API client used for every operation.
  final SpreeClient client;

  /// `GET /customers/me/data_requests` → paged [DataRequest] entries
  /// (most recent first). Auth: KEY+JWT.
  Future<PaginatedResponse<DataRequest>> list({
    ListQuery? list,
    Map<String, String>? query,
    RequestOptions? options,
  }) async {
    final Map<String, String> merged = <String, String>{
      ...?list?.toQueryParameters(),
      ...?query,
    };
    return client.requestPaginated<DataRequest>(
      'GET',
      '/customers/me/data_requests',
      query: merged,
      options: options,
      fromJson: (Object? item) =>
          DataRequest.fromJson(_asObject(item, 'dataRequests.list')),
    );
  }

  /// `GET /customers/me/data_requests/{id}` → single [DataRequest].
  ///
  /// Never carries the download link (verified contract §7).
  /// Auth: KEY+JWT.
  Future<DataRequest> get(String id, {RequestOptions? options}) async {
    final Object? json = await client.request(
      'GET',
      '/customers/me/data_requests/$id',
      options: options,
    );
    return DataRequest.fromJson(_asObject(json, 'dataRequests.get'));
  }

  /// `POST /customers/me/data_requests` → created [DataRequest] in
  /// `awaiting_confirmation` status. Auth: KEY+JWT.
  Future<DataRequest> create({
    required CreateDataRequestParams params,
    RequestOptions? options,
  }) async {
    final Object? json = await client.request(
      'POST',
      '/customers/me/data_requests',
      body: params.toJson(),
      options: options,
    );
    return DataRequest.fromJson(_asObject(json, 'dataRequests.create'));
  }

  /// `GET /data_requests/{token}` → [DataRequest], carrying the download
  /// link when ready. No credential: the email-link [token] (path segment,
  /// percent-encoded by the transport) is the credential — any configured
  /// JWT is deliberately not sent. [options] carries only non-credential
  /// context (locale, timeout, …).
  Future<DataRequest> getByToken(
    String token, {
    RequestOptions? options,
  }) async {
    final Object? json = await client.request(
      'GET',
      '/data_requests/$token',
      options: _withoutCredentials(options),
    );
    return DataRequest.fromJson(_asObject(json, 'dataRequests.getByToken'));
  }

  /// `POST /data_requests/{token}/confirmation` → [DataRequest], starts
  /// processing. No credential (see [getByToken]). Call only on explicit
  /// user gesture — mail scanners prefetch email links (flows §I).
  Future<DataRequest> confirm(String token, {RequestOptions? options}) async {
    final Object? json = await client.request(
      'POST',
      '/data_requests/$token/confirmation',
      options: _withoutCredentials(options),
    );
    return DataRequest.fromJson(_asObject(json, 'dataRequests.confirm'));
  }
}
