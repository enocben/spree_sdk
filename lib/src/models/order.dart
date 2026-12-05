/// Post-purchase order models.
///
/// Freezed immutable models with explicit, contract-verified JSON mappings.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * shapes: `packages/sdk/src/types/generated/{Order,OrderGroup}.ts`;
/// * discriminator: `packages/sdk/src/order-group.ts` (`isOrderGroup`
///   narrows on the `orders` key, which only the group carries);
/// * SPEC `store.yaml#/components/schemas/{Order,OrderGroup}`;
/// * contracts: `doc/research/store-api-contract.md` §4 (`carts.complete`
///   → `Order | OrderGroup`) and §5 (`orders.get` accepts the cart id the
///   checkout was placed from).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart.dart';
import 'meta.dart';

part 'generated/order.freezed.dart';
part 'generated/order.g.dart';
part 'order_class.dart';
part 'order_group.dart';

/// Whether a decoded `carts.complete` / `orders.get` payload is the group
/// a multi-seller cart divided into, rather than one order.
///
/// Keyed on the `orders` key, which only the group carries — the payload has
/// no type discriminator of its own. Direct Dart port of `isOrderGroup` in
/// `packages/sdk/src/order-group.ts`.
bool isOrderGroup(Map<String, Object?> json) => json['orders'] is List;
