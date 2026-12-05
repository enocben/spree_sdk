part of 'params_orders.dart';

/// One claimed unit on a `POST /orders/{id}/claims` body.
///
/// Source: `packages/sdk/src/types/params/CreateClaimParams.ts`
/// (`items` entry).
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreateClaimItem with _$CreateClaimItem {
  const CreateClaimItem._();

  /// Creates a claim item.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateClaimItem({
    @JsonKey(includeIfNull: false) required String lineItemId,
    @JsonKey(includeIfNull: false) required int quantity,
    @JsonKey(includeIfNull: false) String? description,
  }) = _CreateClaimItem;

  /// Originating line item id.
  @override
  String get lineItemId;

  /// Claimed quantity.
  @override
  int get quantity;

  /// What is wrong with the item, when set.
  @override
  String? get description;

  /// Serializes this item to its JSON shape.
}
