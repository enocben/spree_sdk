part of 'params_orders.dart';

/// One returned unit on a `POST /orders/{id}/returns` body.
///
/// Source: `packages/sdk/src/types/params/CreateReturnParams.ts`
/// (`items` entry: "The shipped unit coming back").
@Freezed(fromJson: false, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CreateReturnItem with _$CreateReturnItem {
  const CreateReturnItem._();

  /// Creates a return item.
  @JsonSerializable(
    createFactory: false,
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory CreateReturnItem({
    @JsonKey(includeIfNull: false) required String fulfillmentItemId,
    @JsonKey(includeIfNull: false) required int quantity,
  }) = _CreateReturnItem;

  /// The shipped unit coming back.
  @override
  String get fulfillmentItemId;

  /// Quantity coming back.
  @override
  int get quantity;

  /// Serializes this item to its JSON shape.
}
