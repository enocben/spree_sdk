part of 'params_orders.dart';

/// A customer's standing on a company node.
///
/// Source: `packages/sdk/src/types/generated/CompanyMembership.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompanyMembership with _$CompanyMembership {
  const CompanyMembership._();

  /// Creates a company membership.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CompanyMembership({
    required String id,
    required String companyId,
    required String customerId,
    String? email,
  }) = _CompanyMembership;

  /// Parses a membership from its JSON shape.
  factory CompanyMembership.fromJson(Map<String, Object?> json) =>
      _$CompanyMembershipFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning company node id.
  @override
  String get companyId;

  /// Member customer id.
  @override
  String get customerId;

  /// Member email, when reported.
  @override
  String? get email;

  /// Serializes this membership back to its JSON shape.
}
