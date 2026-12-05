/// Request parameter models for Phase 05 group A (auth, customer account,
/// newsletter, GDPR data requests).
///
/// Freezed immutable parameter objects with explicit, contract-verified JSON.
/// This file is NEW: it only adds the request bodies missing from the
/// existing `models/` files, which are left untouched.
///
/// Evidence (all consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * endpoint/method/auth matrix: `doc/research/store-api-contract.md`
///   sections 1 (auth), 6 (newsletter), 7 (`/customers/me`), 8 (data
///   requests);
/// * flows: `doc/research/authentication-flows.md` sections B, C, D, E, H,
///   I, K;
/// * open unknowns recorded in `doc/research/open-questions.md` Q7
///   (full field lists for `RegisterParams`, password-reset params,
///   address create/update params, newsletter params and data-request
///   params were not printed in the research pass).
///
/// Rule applied throughout (AGENTS.md section 3.1): only fields documented
/// in the sources above are modeled explicitly; every class additionally
/// carries an [extra] map for caller-supplied documented fields so the SDK
/// never invents a field name but never blocks one either. Null values are
/// always omitted from the wire body.
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'generated/params_auth.freezed.dart';
part 'generated/params_auth.g.dart';
part 'login_params.dart';
part 'register_params.dart';
part 'update_customer_params.dart';
part 'address_params.dart';
part 'request_password_reset_params.dart';
part 'reset_password_params.dart';
part 'newsletter_subscribe_params.dart';
part 'newsletter_verify_params.dart';
part 'newsletter_unsubscribe_request_params.dart';
part 'create_data_request_params.dart';
