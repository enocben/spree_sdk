/// B2B company directory, invitations and company orders (Store API only).
///
/// Evidence (consulted 2026-11-22, upstream SHA
/// `d2f38e6ab47618bb57a0062e5640fed3c9b63eb2`):
/// * `packages/sdk/src/store-client.ts` (`account.companies` SRC 1376,
///   `companies.get/update` SRC 1385, `companies.addresses.*` SRC 1396,
///   `companies.members.list/create` SRC 1432, `companies.invitations.*`
///   SRC 1467, `companies.orders.list` SRC 1485,
///   `companyInvitations.lookup/accept` SRC 1502);
/// * contracts: `doc/research/store-api-contract.md` section 8.
///
/// Auth: every company read/write needs a customer JWT plus standing over
/// the node (membership on it or an ancestor); within a company any member
/// may read and manage the directory. Invitation lookup/accept carry the
/// plaintext email token as the credential and need no JWT (acceptance may
/// register the account, or bind to the signed-in customer when called
/// authenticated).
///
/// P2 scope excluded by the owner: member removal
/// (`DELETE /companies/{id}/members/{id}`) and member-side invitation
/// revoke (`DELETE /company_invitations/{id}`) have no SPEC path — neither
/// is implemented here.
library;

import '../client.dart';
import '../models/cart.dart';
import '../models/order.dart';
import '../models/params_orders.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';
part 'account_companies_resource.dart';
part 'companies_resource.dart';
part 'company_addresses_resource.dart';
part 'company_members_resource.dart';
part 'company_invitations_resource.dart';
part 'company_orders_resource.dart';
part 'company_invitation_token_resource.dart';
