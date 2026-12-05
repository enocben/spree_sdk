/// Customer account models.
///
/// Freezed immutable models with explicit, contract-verified JSON mappings.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * shapes: `packages/sdk/src/types/generated/{Customer,NewsletterSubscriber,
///   CustomerGroup}.ts` and `packages/sdk/src/types/index.ts` (re-exports);
/// * SPEC `store.yaml#/components/schemas/{Customer,NewsletterSubscriber,
///   CustomerGroup}`;
/// * contracts: `doc/research/store-api-contract.md` §7
///   (`GET/PATCH /customers/me`, address CRUD, `dataRequests`, `creditCards`,
///   `gift_cards`, `store_credits`, `digital_links`, `orders`).
///
/// Addresses, gift cards and store credits reuse the cart models
/// ([Address], [GiftCard], [StoreCredit] from `cart.dart`): the SPEC and TS
/// types are the same serializer in both surfaces.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart.dart';
import 'meta.dart';

export 'cart.dart' show Address, AddressOwner, GiftCard, StoreCredit;
part 'generated/customer.freezed.dart';
part 'generated/customer.g.dart';
part 'customer_group.dart';
part 'newsletter_subscriber.dart';
part 'customer_class.dart';
