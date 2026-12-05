part of 'params_orders.dart';

/// A pending invitation to join a company.
///
/// Source: `packages/sdk/src/types/generated/CompanyInvitation.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompanyInvitation with _$CompanyInvitation {
  const CompanyInvitation._();

  /// Creates a company invitation.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CompanyInvitation({
    required String id,
    required String email,
    String? expiresAt,
    required String companyId,
    required CompanyInvitationStatus status,
  }) = _CompanyInvitation;

  /// Parses an invitation from its JSON shape.
  factory CompanyInvitation.fromJson(Map<String, Object?> json) =>
      _$CompanyInvitationFromJson(json);

  /// Unique identifier.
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

  /// Serializes this invitation back to its JSON shape.
}
