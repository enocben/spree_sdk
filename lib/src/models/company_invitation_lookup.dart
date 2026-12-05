part of 'params_orders.dart';

/// An invitation looked up by its email token, with its context.
///
/// Source: `packages/sdk/src/store-client.ts`
/// (`companyInvitations.lookup` returns
/// `CompanyInvitation & {company_name, store_name}`).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompanyInvitationLookup with _$CompanyInvitationLookup {
  const CompanyInvitationLookup._();

  /// Creates an invitation lookup result.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CompanyInvitationLookup({
    required String id,
    required String email,
    String? expiresAt,
    required String companyId,
    required CompanyInvitationStatus status,
    required String companyName,
    required String storeName,
  }) = _CompanyInvitationLookup;

  /// Parses a lookup result from its JSON shape.
  factory CompanyInvitationLookup.fromJson(Map<String, Object?> json) =>
      _$CompanyInvitationLookupFromJson(json);

  /// The looked-up invitation.
  CompanyInvitation get invitation => CompanyInvitation(
    id: id,
    email: email,
    expiresAt: expiresAt,
    companyId: companyId,
    status: status,
  );

  /// Inviting company name.
  @override
  String get id;

  /// Invitee email.
  @override
  String get email;

  /// Expiry timestamp, when set.
  @override
  String? get expiresAt;

  /// Inviting company node id.
  @override
  String get companyId;

  /// Invitation status.
  @override
  CompanyInvitationStatus get status;

  /// Inviting company name.
  @override
  String get companyName;

  /// Owning store name.
  @override
  String get storeName;

  /// Serializes this result back to its JSON shape.
}
