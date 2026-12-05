part of 'params_orders.dart';

/// Body for `PATCH /companies/{id}`.
///
/// Source: `packages/sdk/src/types/params/UpdateCompanyParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class UpdateCompanyParams with _$UpdateCompanyParams {
  const UpdateCompanyParams._();

  /// Creates company update params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory UpdateCompanyParams({
    @JsonKey(includeIfNull: false) String? name,
  }) = _UpdateCompanyParams;

  /// New company name, when set.
  @override
  String? get name;

  /// Serializes these params to their JSON shape.
}
