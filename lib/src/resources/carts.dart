/// Cart and checkout operations (Store API).
///
/// Contracts: `doc/research/store-api-contract.md` §4
/// (`GET /carts`, `GET /carts/{id}`, `POST /carts`, `PATCH /carts/{id}`,
/// `DELETE /carts/{id}`, `PATCH /carts/{id}/associate`,
/// `POST /carts/{id}/complete`, `GET /carts/{id}/addresses`,
/// `POST|PATCH|DELETE /carts/{id}/items[/{id}]`,
/// `POST|DELETE /carts/{id}/discount_codes[/{id}]`,
/// `POST|DELETE /carts/{id}/gift_cards[/{id}]`,
/// `PATCH /carts/{id}/fulfillments/{id}`,
/// `POST /carts/{id}/payments`,
/// `POST|DELETE /carts/{id}/store_credits`); parity matrix rows 11–17.
///
/// Guest credential: the cart `token` from create travels via
/// `RequestOptions(spreeToken: …)` as `x-spree-token` (verified contract
/// §4). Mutating operations are never retried without an explicit
/// `Idempotency-Key` (AGENTS.md §3.9); pass one via `RequestOptions`
/// where the server documents support (contract §4).
///
/// P2 exclusions (not implemented): `POST /carts/{id}/po_document` and
/// `PATCH /carts/{id}/tax_identifier` — SPEC-only routes with no TS SDK
/// method to copy behavior from (open-questions.md Q2, contract §9).
library;

import '../client.dart';
import '../models/cart.dart';
import '../models/order.dart';
import '../models/params_checkout.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';
part 'completed_checkout.dart';
part 'completed_order.dart';
part 'completed_order_group.dart';
part 'carts_resource.dart';

/// Casts a decoded single-resource body to its JSON object shape.
Map<String, Object?> _asMap(Object? json) {
  if (json is Map<String, Object?>) {
    return json;
  }
  if (json is Map) {
    return Map<String, Object?>.from(json);
  }
  throw StateError('Expected a JSON object but got ${json.runtimeType}.');
}
