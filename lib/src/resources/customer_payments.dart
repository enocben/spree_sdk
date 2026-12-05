/// Saved payment instruments and payment setup sessions (Store API only).
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * `packages/sdk/src/store-client.ts` (`customer.creditCards` SRC 1144,
///   `customer.giftCards` SRC 1174, `customer.storeCredits` SRC 1199,
///   `customer.digitalLinks` SRC 1225, `customer.paymentSetupSessions`
///   SRC 1281);
/// * contracts: `doc/research/store-api-contract.md` section 7.
///
/// All reads here are under `/customers/me` and require the customer JWT.
/// P2 scope excluded by the owner: single-gets for gift cards, store
/// credits and digital links have no SPEC collection-item path (the SPEC
/// additionally exposes only `GET /digital_links/{token}`, which has no
/// SDK method) — only LIST is implemented for those three.
library;

import '../client.dart';
import '../models/cart.dart';
import '../models/params_orders.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';
part 'customer_credit_cards_resource.dart';
part 'customer_gift_cards_resource.dart';
part 'customer_store_credits_resource.dart';
part 'customer_digital_links_resource.dart';
part 'payment_setup_sessions_resource.dart';
