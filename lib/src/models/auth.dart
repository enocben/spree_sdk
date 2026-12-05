/// Authentication models for the Spree Store API.
///
/// Immutable models use Freezed for value semantics and keep their verified
/// JSON mappings explicit.
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * `AuthTokens` shape: `packages/sdk/src/types/index.ts` —
///   `{token, refresh_token, user: {id, email, first_name, last_name}}`;
/// * SPEC `store.yaml#/components/schemas/AuthResponse` types `user` as the
///   full `Customer` schema (conflict recorded as Q4 in
///   `doc/research/open-questions.md`). Per the task brief this file models
///   the documented superset: the SDK fields plus the SPEC-documented
///   customer fields, all SPEC extras nullable;
/// * SPEC `store.yaml#/components/schemas/Customer` for the extra fields
///   (`phone`, `accepts_email_marketing`,
///   `email_marketing_consent_updated_at`, `full_name`,
///   `available_store_credit_total`);
/// * login/refresh/logout contracts: `doc/research/store-api-contract.md` §1
///   (`POST /auth/login`, `POST /auth/refresh`, `POST /auth/logout`).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/auth.freezed.dart';
part 'generated/auth.g.dart';
part 'auth_tokens.dart';
part 'auth_user.dart';
