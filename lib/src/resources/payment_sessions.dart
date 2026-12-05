/// Cart payment-session operations for provider-delegated payments such as
/// Stripe (Store API).
///
/// Contracts: `doc/research/store-api-contract.md` §4
/// (`POST /carts/{id}/payment_sessions`,
/// `GET /carts/{id}/payment_sessions/{id}`,
/// `PATCH /carts/{id}/payment_sessions/{id}`,
/// `PATCH /carts/{id}/payment_sessions/{id}/complete`);
/// parity matrix row 16. Auth: customer JWT or guest cart token
/// (`KEY+JWT/TOKEN`, inferred — the exact per-endpoint credential matrix
/// is still open, open-questions.md Q6).
///
/// Payment-session mutations are never retried without an explicit
/// `Idempotency-Key` (AGENTS.md §3.9).
library;

import '../client.dart';
import '../models/meta.dart';
import '../models/params_checkout.dart';
import '../transport/request_options.dart';
part 'payment_session.dart';
part 'payment_sessions_resource.dart';

/// Casts a decoded body to its JSON object shape.
Map<String, Object?> _asMap(Object? json) {
  if (json is Map<String, Object?>) {
    return json;
  }
  if (json is Map) {
    return Map<String, Object?>.from(json);
  }
  throw StateError('Expected a JSON object but got ${json.runtimeType}.');
}
