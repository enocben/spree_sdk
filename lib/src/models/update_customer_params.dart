part of 'params_auth.dart';

/// Body for `PATCH /customers/me`.
///
/// Verified endpoint + auth (contract §7: KEY+JWT); the upstream
/// `UpdateCustomerParams` field list is unknown (open-questions Q7), so
/// only the commonly documented profile fields are explicit and everything
/// else travels via [extra].
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class UpdateCustomerParams with _$UpdateCustomerParams {
  const UpdateCustomerParams._();

  /// Creates customer-update parameters.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateCustomerParams({
    @JsonKey(includeIfNull: false) String? email,
    @JsonKey(includeIfNull: false) String? firstName,
    @JsonKey(includeIfNull: false) String? lastName,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) bool? acceptsEmailMarketing,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(<String, Object?>{})
    Map<String, Object?> extra,
  }) = _UpdateCustomerParams;

  /// New email, when the store allows changing it here.
  @override
  String? get email;

  /// New first name.
  @override
  String? get firstName;

  /// New last name.
  @override
  String? get lastName;

  /// New phone number.
  @override
  String? get phone;

  /// Marketing opt-in flag.
  @override
  bool? get acceptsEmailMarketing;

  /// Additional documented body fields (never invented by the SDK).
  @override
  Map<String, Object?> get extra;

  /// Serializes this body, omitting nulls.
  Map<String, Object?> toJson() => <String, Object?>{
    ..._$UpdateCustomerParamsToJson(this as _UpdateCustomerParams),
    ...extra,
  };
}
