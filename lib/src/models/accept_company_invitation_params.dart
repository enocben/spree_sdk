part of 'params_orders.dart';

/// Body for `POST /company_invitations/{token}/accept`.
///
/// Source: `packages/sdk/src/types/params/AcceptCompanyInvitationParams.ts`.
/// Pass a registration payload for a new account (it is created with the
/// invited email), or call authenticated to bind the invitation to the
/// signed-in customer. Defaults to `{}` upstream.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AcceptCompanyInvitationParams
    with _$AcceptCompanyInvitationParams {
  const AcceptCompanyInvitationParams._();

  /// Creates invitation-accept params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory AcceptCompanyInvitationParams({
    @JsonKey(includeIfNull: false) String? firstName,
    @JsonKey(includeIfNull: false) String? lastName,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) String? password,
    @JsonKey(includeIfNull: false) String? passwordConfirmation,
  }) = _AcceptCompanyInvitationParams;

  /// First name, when registering.
  @override
  String? get firstName;

  /// Last name, when registering.
  @override
  String? get lastName;

  /// Phone, when registering.
  @override
  String? get phone;

  /// Password, when registering.
  @override
  String? get password;

  /// Password confirmation, when registering.
  @override
  String? get passwordConfirmation;
}
