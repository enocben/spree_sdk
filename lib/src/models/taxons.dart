/// Catalog taxonomy models: categories, sellers, collections.
///
/// Freezed immutable models with explicit, contract-verified JSON mappings.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * shapes: `packages/sdk/src/types/generated/{Category,Seller,Collection}.ts`
///   and `packages/sdk/src/types/index.ts` (re-exports);
/// * SPEC `store.yaml#/components/schemas/{Category,Seller,Collection}`;
/// * contracts: `doc/research/store-api-contract.md` §2
///   (`GET /categories[/{id}]`, `GET /sellers[/{id}]`,
///   `GET /collections[/{id}]`,
///   `GET /collections/{id}/products`).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'meta.dart';

part 'generated/taxons.freezed.dart';
part 'generated/taxons.g.dart';
part 'category.dart';
part 'seller.dart';
part 'collection.dart';
