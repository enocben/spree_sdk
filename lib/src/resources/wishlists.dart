/// Wishlists and wishlist items (Store API only).
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * `packages/sdk/src/store-client.ts` (`wishlists.list` SRC 1540,
///   `wishlists.get` SRC 1553, `wishlists.create` SRC 1562,
///   `wishlists.update` SRC 1575, `wishlists.delete` SRC 1584,
///   `wishlists.items.create` SRC 1598, `wishlists.items.update` SRC 1612,
///   `wishlists.items.delete` SRC 1621);
/// * contracts: `doc/research/store-api-contract.md` section 8.
///
/// Auth: account-scoped; the customer JWT is required.
library;

import '../client.dart';
import '../models/params_orders.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';
part 'wishlists_resource.dart';
part 'wishlist_items_resource.dart';
