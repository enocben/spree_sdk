/// Group-C models: post-purchase, B2B and payment-setup shapes.
///
/// Freezed immutable models and parameter objects with explicit JSON mappings.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * response shapes: `packages/sdk/src/types/generated/{Return,
///   ReturnLineItem, ReturnReason, Claim, ClaimLineItem, ClaimReason,
///   CreditCard, PaymentSetupSession, Wishlist, WishlistItem, Company,
///   CompanyMembership, CompanyInvitation}.ts`;
/// * enum values: `packages/core/src/enums.generated.ts`
///   (`RETURN_STATUSES`, `CLAIM_STATUSES`, `CLAIM_RESOLUTIONS`,
///   `COMPANY_KINDS`, `COMPANY_INVITATION_STATUSES`,
///   `PAYMENT_SETUP_SESSION_STATUSES`);
/// * request bodies: `packages/sdk/src/types/params/{CreateReturnParams,
///   CreateClaimParams, CreateWishlistParams, UpdateWishlistParams,
///   CreateWishlistItemParams, UpdateWishlistItemParams,
///   CreatePaymentSetupSessionParams, CompletePaymentSetupSessionParams,
///   UpdateCompanyParams, CompanyAddressCreateParams,
///   CompanyAddressUpdateParams, AddCompanyMemberParams,
///   AcceptCompanyInvitationParams}.ts` (auto-generated from the SPEC
///   request schemas);
/// * contracts: `doc/research/store-api-contract.md` sections 5, 7 and 8
///   (method/path/auth/envelope per operation).
///
/// Conventions (ADR-002 + file-ownership table 2):
/// * nullable exactly where the API omits or nulls the field;
/// * open enums (documented as built-ins that extensions may extend) map
///   unknown strings to the documented `unknown` fallback, never throw;
/// * closed enums (documented as "every value") parse strictly;
/// * money stays a decimal `String`;
/// * deprecated `display_*` serializer fields are intentionally omitted
///   (slated for removal in 6.5), matching the rest of the package;
/// * nested `variant`/`product` payloads on line items are kept as raw maps:
///   no typed union exists for the embedded expansion shape and retyping
///   `Variant` here would duplicate `product.dart` (Limitation, see the
///   handoff in `OrdersResource` tests).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cart.dart';
import 'meta.dart';

part 'generated/params_orders.freezed.dart';
part 'generated/params_orders.g.dart';
part 'return_reason.dart';
part 'claim_reason.dart';
part 'return_line_item.dart';
part 'return.dart';
part 'claim_line_item.dart';
part 'claim.dart';
part 'credit_card.dart';
part 'payment_setup_session.dart';
part 'wishlist.dart';
part 'wishlist_item.dart';
part 'company_ancestor.dart';
part 'company.dart';
part 'company_membership.dart';
part 'company_invitation.dart';
part 'account_company.dart';
part 'company_invitation_lookup.dart';
part 'create_return_item.dart';
part 'create_return_params.dart';
part 'create_claim_item.dart';
part 'create_claim_params.dart';
part 'create_wishlist_params.dart';
part 'update_wishlist_params.dart';
part 'create_wishlist_item_params.dart';
part 'update_wishlist_item_params.dart';
part 'create_payment_setup_session_params.dart';
part 'complete_payment_setup_session_params.dart';
part 'update_company_params.dart';
part 'company_address_create_params.dart';
part 'company_address_update_params.dart';
part 'add_company_member_params.dart';
part 'accept_company_invitation_params.dart';

/// Lifecycle status of a return.
///
/// Source: `packages/sdk/src/types/generated/Return.ts` (`ReturnStatus`),
/// values `packages/core/src/enums.generated.ts` (`RETURN_STATUSES`).
/// Built-in values; extensions may add more, so unknown input maps to
/// [unknown] instead of throwing.
@JsonEnum(valueField: 'value')
enum ReturnStatus {
  /// Wire value `requested`.
  requested('requested'),

  /// Wire value `approved`.
  approved('approved'),

  /// Wire value `received`.
  received('received'),

  /// Wire value `refunded`.
  refunded('refunded'),

  /// Wire value `canceled`.
  canceled('canceled'),

  /// Fallback for values the SDK does not know yet.
  /// Never thrown by [fromJson]; unrecognized input maps here.
  unknown('');

  const ReturnStatus(this.value);

  /// The wire string sent to / received from the Store API.
  final String value;

  static final Map<String, ReturnStatus> _byValue = <String, ReturnStatus>{
    for (final v in ReturnStatus.values) v.value: v,
  };

  /// Parses [json]; returns [unknown] for anything unrecognized,
  /// including `null` and non-string input. Never throws.
  static ReturnStatus fromJson(Object? json) => json is String
      ? (_byValue[json] ?? ReturnStatus.unknown)
      : ReturnStatus.unknown;

  /// The wire string for this value.
  String toJson() => value;
}

/// Lifecycle status of a claim.
///
/// Source: `packages/sdk/src/types/generated/Claim.ts` (`ClaimStatus`),
/// values `packages/core/src/enums.generated.ts` (`CLAIM_STATUSES`).
/// Built-in values; extensions may add more, so unknown input maps to
/// [unknown] instead of throwing.
@JsonEnum(valueField: 'value')
enum ClaimStatus {
  /// Wire value `open`.
  open('open'),

  /// Wire value `approved`.
  approved('approved'),

  /// Wire value `resolved`.
  resolved('resolved'),

  /// Wire value `denied`.
  denied('denied'),

  /// Wire value `canceled`.
  canceled('canceled'),

  /// Fallback for values the SDK does not know yet.
  /// Never thrown by [fromJson]; unrecognized input maps here.
  unknown('');

  const ClaimStatus(this.value);

  /// The wire string sent to / received from the Store API.
  final String value;

  static final Map<String, ClaimStatus> _byValue = <String, ClaimStatus>{
    for (final v in ClaimStatus.values) v.value: v,
  };

  /// Parses [json]; returns [unknown] for anything unrecognized,
  /// including `null` and non-string input. Never throws.
  static ClaimStatus fromJson(Object? json) => json is String
      ? (_byValue[json] ?? ClaimStatus.unknown)
      : ClaimStatus.unknown;

  /// The wire string for this value.
  String toJson() => value;
}

/// How a claim was resolved.
///
/// Source: `packages/sdk/src/types/generated/Claim.ts`
/// (`ClaimResolution`), values `packages/core/src/enums.generated.ts`
/// (`CLAIM_RESOLUTIONS`). Documents every value, so parsing is strict.
@JsonEnum(valueField: 'value')
enum ClaimResolution {
  /// Wire value `refund`.
  refund('refund'),

  /// Wire value `replacement`.
  replacement('replacement'),

  /// Wire value `refund_and_replacement`.
  refundAndReplacement('refund_and_replacement');

  const ClaimResolution(this.value);

  /// The wire string sent to / received from the Store API.
  final String value;

  static final Map<String, ClaimResolution> _byValue =
      <String, ClaimResolution>{
        for (final v in ClaimResolution.values) v.value: v,
      };

  /// Parses [json]; throws [ArgumentError] for anything unrecognized.
  static ClaimResolution fromJson(Object? json) {
    final ClaimResolution? parsed = json is String ? _byValue[json] : null;
    if (parsed == null) {
      throw ArgumentError.value(json, 'json', 'unknown ClaimResolution');
    }
    return parsed;
  }

  /// The wire string for this value.
  String toJson() => value;
}

/// Kind of a B2B company node.
///
/// Source: `packages/sdk/src/types/generated/Company.ts` (`CompanyKind`),
/// values `packages/core/src/enums.generated.ts` (`COMPANY_KINDS`).
/// Documents every value, so parsing is strict.
@JsonEnum(valueField: 'value')
enum CompanyKind {
  /// Wire value `company`.
  company('company'),

  /// Wire value `division`.
  division('division');

  const CompanyKind(this.value);

  /// The wire string sent to / received from the Store API.
  final String value;

  static final Map<String, CompanyKind> _byValue = <String, CompanyKind>{
    for (final v in CompanyKind.values) v.value: v,
  };

  /// Parses [json]; throws [ArgumentError] for anything unrecognized.
  static CompanyKind fromJson(Object? json) {
    final CompanyKind? parsed = json is String ? _byValue[json] : null;
    if (parsed == null) {
      throw ArgumentError.value(json, 'json', 'unknown CompanyKind');
    }
    return parsed;
  }

  /// The wire string for this value.
  String toJson() => value;
}

/// Lifecycle status of a company invitation.
///
/// Source: `packages/sdk/src/types/generated/CompanyInvitation.ts`
/// (`CompanyInvitationStatus`), values
/// `packages/core/src/enums.generated.ts` (`COMPANY_INVITATION_STATUSES`).
/// Documents every value, so parsing is strict.
@JsonEnum(valueField: 'value')
enum CompanyInvitationStatus {
  /// Wire value `pending`.
  pending('pending'),

  /// Wire value `accepted`.
  accepted('accepted'),

  /// Wire value `revoked`.
  revoked('revoked'),

  /// Wire value `expired`.
  expired('expired');

  const CompanyInvitationStatus(this.value);

  /// The wire string sent to / received from the Store API.
  final String value;

  static final Map<String, CompanyInvitationStatus> _byValue =
      <String, CompanyInvitationStatus>{
        for (final v in CompanyInvitationStatus.values) v.value: v,
      };

  /// Parses [json]; throws [ArgumentError] for anything unrecognized.
  static CompanyInvitationStatus fromJson(Object? json) {
    final CompanyInvitationStatus? parsed = json is String
        ? _byValue[json]
        : null;
    if (parsed == null) {
      throw ArgumentError.value(
        json,
        'json',
        'unknown CompanyInvitationStatus',
      );
    }
    return parsed;
  }

  /// The wire string for this value.
  String toJson() => value;
}

/// Lifecycle status of a payment setup session.
///
/// Source: `packages/sdk/src/types/generated/PaymentSetupSession.ts`
/// (`PaymentSetupSessionStatus`), values
/// `packages/core/src/enums.generated.ts`
/// (`PAYMENT_SETUP_SESSION_STATUSES`). Built-in values; extensions may add
/// more, so unknown input maps to [unknown] instead of throwing.
@JsonEnum(valueField: 'value')
enum PaymentSetupSessionStatus {
  /// Wire value `pending`.
  pending('pending'),

  /// Wire value `processing`.
  processing('processing'),

  /// Wire value `completed`.
  completed('completed'),

  /// Wire value `failed`.
  failed('failed'),

  /// Wire value `canceled`.
  canceled('canceled'),

  /// Wire value `expired`.
  expired('expired'),

  /// Fallback for values the SDK does not know yet.
  /// Never thrown by [fromJson]; unrecognized input maps here.
  unknown('');

  const PaymentSetupSessionStatus(this.value);

  /// The wire string sent to / received from the Store API.
  final String value;

  static final Map<String, PaymentSetupSessionStatus> _byValue =
      <String, PaymentSetupSessionStatus>{
        for (final v in PaymentSetupSessionStatus.values) v.value: v,
      };

  /// Parses [json]; returns [unknown] for anything unrecognized,
  /// including `null` and non-string input. Never throws.
  static PaymentSetupSessionStatus fromJson(Object? json) => json is String
      ? (_byValue[json] ?? PaymentSetupSessionStatus.unknown)
      : PaymentSetupSessionStatus.unknown;

  /// The wire string for this value.
  String toJson() => value;
}
