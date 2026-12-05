part of 'params_orders.dart';

/// Body for `POST /orders/{id}/claims`.
///
/// Source: `packages/sdk/src/types/params/CreateClaimParams.ts`.
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreateClaimParams with _$CreateClaimParams {
  const CreateClaimParams._();

  /// Creates claim params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateClaimParams({
    @JsonKey(includeIfNull: false) required List<CreateClaimItem> items,
    @JsonKey(includeIfNull: false) String? reasonId,
    @JsonKey(includeIfNull: false) String? memo,
  }) = _CreateClaimParams;

  /// The claimed units.
  @override
  List<CreateClaimItem> get items;

  /// One of the store's claim reasons, when set.
  @override
  String? get reasonId;

  /// Customer memo, when set.
  @override
  String? get memo;

  /// Serializes these params to their JSON shape.
}
