part of 'params_orders.dart';

/// Body for `POST /orders/{id}/returns`.
///
/// Source: `packages/sdk/src/types/params/CreateReturnParams.ts`. A
/// rejected request comes back as a 422 (verified: contract section 5,
/// `returns.create.validate`).
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreateReturnParams with _$CreateReturnParams {
  const CreateReturnParams._();

  /// Creates return params.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateReturnParams({
    @JsonKey(includeIfNull: false) required List<CreateReturnItem> items,
    @JsonKey(includeIfNull: false) String? reasonId,
    @JsonKey(includeIfNull: false) String? memo,
  }) = _CreateReturnParams;

  /// The fulfilled units coming back: `fulfillment_item_id` rather than a
  /// line item id, because a return is against a shipped unit.
  @override
  List<CreateReturnItem> get items;

  /// One of the store's return reasons, when set.
  @override
  String? get reasonId;

  /// Customer memo, when set.
  @override
  String? get memo;

  /// Serializes these params to their JSON shape.
}
