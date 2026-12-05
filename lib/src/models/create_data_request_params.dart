part of 'params_auth.dart';

/// Body for `POST /customers/me/data_requests`.
///
/// Verified (contract §7, flows §I): `CreateDataRequestParams?` with
/// `redirect_url`; erasure requests need `current_password`. The request
/// starts in `awaiting_confirmation` until the email link is confirmed.
/// Request `type` values are not pinned by the research pass and stay a
/// plain string. Auth: KEY+JWT.
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class CreateDataRequestParams with _$CreateDataRequestParams {
  const CreateDataRequestParams._();

  /// Creates data-request parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateDataRequestParams({
    @JsonKey(includeIfNull: false) String? type,
    @JsonKey(includeIfNull: false) String? redirectUrl,
    @JsonKey(includeIfNull: false) String? currentPassword,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _CreateDataRequestParams;

  /// Request type (server-defined; e.g. export/erasure — unpinned).
  @override
  String? get type;

  /// Redirect URL the confirmation email link appends the token to.
  @override
  String? get redirectUrl;

  /// Current password (required by the server for erasure requests).
  @override
  String? get currentPassword;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$CreateDataRequestParamsToJson(this as _CreateDataRequestParams),
    ...extra,
  };
}
