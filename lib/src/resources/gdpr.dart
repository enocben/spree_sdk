/// GDPR data-request resource for the Spree Store API (Phase 05 group A).
///
/// Verified contracts (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * `doc/research/store-api-contract.md` §7 (`customer.dataRequests.
///   list/get/create`, KEY+JWT) and §8 (`dataRequests.get/confirm` by
///   email-link token, no credential — the token IS the credential);
/// * `doc/research/authentication-flows.md` §I — double opt-in: create
///   yields `awaiting_confirmation`, the confirmation email appends the
///   token to `redirect_url`, confirmation must run on user gesture (mail
///   scanners prefetch links), `GET` by token later carries the download
///   link when ready; the authenticated `get` never carries the download
///   link; erasure requests need `current_password`.
///
/// [DataRequest] is modeled permissively on purpose: the research pass did
/// not pin the SPEC schema beyond `status` and the download-link rule
/// (open-questions Q7), so documented fields are nullable and the full
/// server payload is retained in [DataRequest.raw].
///
/// Auth rule: list/get/create require the customer JWT (KEY+JWT, forwarded
/// via [options]); token get/confirm send no JWT (the path token is the
/// credential). Mutations are never retried by this resource
/// (AGENTS.md §3.9).
library;

import '../client.dart';
import '../errors/decode_error.dart';
import '../models/params_auth.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';

export '../models/params_auth.dart' show CreateDataRequestParams;
part 'data_request.dart';
part 'gdpr_resource.dart';

/// Copies [options] without any credential, preserving only the
/// non-credential context for the token-based (credential-less) endpoints.
///
/// The empty-string [RequestOptions.token] is intentional: [SpreeClient]
/// only sends `Authorization` for non-empty tokens and only consults the
/// configured provider when the per-request token is null, so `''` blocks
/// both paths and guarantees no credential is attached.
RequestOptions _withoutCredentials(RequestOptions? options) => RequestOptions(
  token: '',
  locale: options?.locale,
  currency: options?.currency,
  country: options?.country,
  channel: options?.channel,
  headers: options?.headers,
  timeout: options?.timeout,
);

/// Throws [SpreeDecodeError] unless [json] is a JSON object.
Map<String, Object?> _asObject(Object? json, String operation) {
  if (json is Map<String, Object?>) {
    return json;
  }
  if (json is Map) {
    return json.map(
      (Object? key, Object? value) =>
          MapEntry<String, Object?>(key.toString(), value),
    );
  }
  throw SpreeDecodeError(
    expected: '$operation response object',
    actual: json == null ? 'null' : json.runtimeType.toString(),
  );
}
