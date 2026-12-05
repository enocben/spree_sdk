/// Checkout and payment request parameters for cart operations.
///
/// Freezed immutable parameter bags with explicit, contract-verified JSON.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * param names: `packages/sdk/src/types/params/*.ts`
///   (`UpdateCartParams`, `AddLineItemParams`, `UpdateLineItemParams`,
///   `CreatePaymentParams`, `CreatePaymentSessionParams`,
///   `UpdatePaymentSessionParams`, `CompletePaymentSessionParams`,
///   `UpdateFulfillmentParams`);
/// * contracts: `doc/research/store-api-contract.md` §4 (`SRC 560` update,
///   `SRC 632` items create `{variant_id, quantity, …}`,
///   `SRC 648` items update, `SRC 727` fulfillments update selecting the
///   delivery rate, `SRC 747` direct payments for non-session methods,
///   `SRC 764/774/791/807` payment sessions);
/// * money is always a decimal string, never a number
///   (`docs/developer/sdk/configuration.mdx` "Monetary Amounts").
///
/// Only the fields marked *verified* below are sent under their own names.
/// Every class also carries an [extra] passthrough map for server fields
/// whose exact upstream/SPEC shape is still unknown (open-questions.md Q7:
/// full field lists were not extracted in the research pass). Nothing is
/// invented: unknown fields are never guessed, they are forwarded verbatim
/// when the caller supplies them.
///
/// Checkout and payment mutations are never retried blindly (AGENTS.md
/// §3.9): pass an `Idempotency-Key` via `RequestOptions` only where the
/// server documents support (contract §4: cart create/update/items,
/// payments, store credit, complete).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/params_checkout.freezed.dart';
part 'generated/params_checkout.g.dart';
part 'update_cart_params.dart';
part 'add_line_item_params.dart';
part 'update_line_item_params.dart';
part 'create_payment_params.dart';
part 'create_payment_session_params.dart';
part 'update_payment_session_params.dart';
part 'complete_payment_session_params.dart';
part 'update_fulfillment_params.dart';
