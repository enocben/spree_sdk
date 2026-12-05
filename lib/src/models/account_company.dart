part of 'params_orders.dart';

/// One entry of the signed-in buyer's company directory.
///
/// Source: `packages/sdk/src/store-client.ts` (`account.companies` returns
/// `{data: Array<CompanyMembership & {company: Company}>}`).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AccountCompany with _$AccountCompany {
  const AccountCompany._();

  /// Creates a directory entry.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory AccountCompany({
    required String id,
    required String companyId,
    required String customerId,
    String? email,
    required Company company,
  }) = _AccountCompany;

  /// Parses the flattened membership fields and embedded company.
  factory AccountCompany.fromJson(Map<String, Object?> json) =>
      _$AccountCompanyFromJson(json);

  /// The buyer's membership on the node.
  CompanyMembership get membership => CompanyMembership(
    id: id,
    companyId: companyId,
    customerId: customerId,
    email: email,
  );

  /// The company node.
  @override
  Company get company;

  /// Serializes this entry back to its JSON shape.
}
