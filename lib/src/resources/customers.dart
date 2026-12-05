/// Customer-account resource for the Spree Store API (Phase 05 group A).
///
/// Verified contracts (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * `doc/research/store-api-contract.md` §7 — `customer.get/update`
///   (`GET`/`PATCH /customers/me`) and `customer.addresses.*` CRUD paths,
///   all KEY+JWT (the `/customers/me` surface is the authenticated surface;
///   see `doc/research/authentication-flows.md` §3);
/// * response shapes: `Customer` and `Address` (SPEC serializers, shared
///   with the cart models).
///
/// Auth rule (AGENTS.md §6): every operation below requires the customer
/// JWT — pass it explicitly per call via [RequestOptions.token] (or a
/// configured provider). No credentials are persisted and mutations are
/// never retried by this resource.
library;

import '../client.dart';
import '../errors/decode_error.dart';
import '../models/customer.dart';
import '../models/params_auth.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';

export '../models/params_auth.dart' show AddressParams, UpdateCustomerParams;
part 'customer_resource.dart';
part 'customer_addresses_resource.dart';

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
