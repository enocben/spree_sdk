/// Cart and checkout models.
///
/// Freezed immutable models with explicit, contract-verified JSON mappings.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * shapes: `packages/sdk/src/types/generated/{Cart,LineItem,Address,
///   AddressOwner,Fulfillment,DeliveryRate,DeliveryMethod,Delivery,
///   StockLocation,FreightSummary,Payment,PaymentMethod,GiftCard,StoreCredit,
///   TaxLine,Fee,AppliedPromotion,Discount,DigitalLink}.ts` and
///   `packages/sdk/src/types/index.ts` (`CartWarning`, `CheckoutRequirement`,
///   deprecated `Discount = AppliedPromotion` alias);
/// * SPEC `store.yaml#/components/schemas/` for the same names
///   (`Discount` carries `code`/`value`/`amount`; `AppliedPromotion` carries
///   `promotion_id`/`name`/`code`/`amount`);
/// * contracts: `doc/research/store-api-contract.md` §4 (cart ops, guest
///   credential via `spreeToken`, discount-code apply/remove bodies
///   `{code}`, store-credit apply `{amount?}` decimal string).
///
/// Task-label mapping: the brief's `Adjustment` is covered by the three
/// upstream/SPEC adjustment-breakdown types [AppliedPromotion], [Fee] and
/// [TaxLine] (no standalone `Adjustment` serializer exists upstream —
/// verified: no `Adjustment.ts` in `packages/sdk/src/types/generated/`);
/// `Shipment/rate` is covered by [Fulfillment], [DeliveryRate],
/// [DeliveryMethod], [Delivery] and [StockLocation] (no `Shipment`
/// serializer exists upstream — verified: no `Shipment.ts`); `DiscountCode`
/// mirrors the SPEC `Discount` schema plus the `{code}` apply/remove
/// payloads (contract §4, `SRC 672/683`).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'meta.dart';
import 'product.dart';
import 'taxons.dart';

part 'generated/cart.freezed.dart';
part 'generated/cart.g.dart';
part 'address_owner.dart';
part 'address.dart';
part 'cart_warning.dart';
part 'checkout_requirement.dart';
part 'tax_line.dart';
part 'applied_promotion.dart';
part 'discount_code.dart';
part 'fee.dart';
part 'digital_link.dart';
part 'line_item.dart';
part 'freight_summary.dart';
part 'stock_location.dart';
part 'delivery_method.dart';
part 'delivery.dart';
part 'delivery_rate.dart';
part 'fulfillment_item.dart';
part 'fulfillment.dart';
part 'payment_method.dart';
part 'payment.dart';
part 'gift_card.dart';
part 'store_credit.dart';
part 'cart_class.dart';
