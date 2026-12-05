part of 'params_orders.dart';

/// Body for `POST /companies/{id}/members`: invites a person by email.
///
/// Source: `packages/sdk/src/types/params/AddCompanyMemberParams.ts`.
/// Even an existing customer joins only by accepting the emailed
/// invitation, so this always returns the invitation.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AddCompanyMemberParams with _$AddCompanyMemberParams {
  const AddCompanyMemberParams._();

  /// Creates member-invite params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory AddCompanyMemberParams({
    @JsonKey(includeIfNull: false) required String customerEmail,
  }) = _AddCompanyMemberParams;

  /// Invitee email.
  @override
  String get customerEmail;

  /// Serializes these params to their JSON shape.
}
