part of 'params_orders.dart';

/// A return reason of the store.
///
/// Source: `packages/sdk/src/types/generated/ReturnReason.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ReturnReason with _$ReturnReason {
  const ReturnReason._();

  /// Creates a return reason.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ReturnReason({
    required String id,
    required String name,
    required bool active,
  }) = _ReturnReason;

  /// Parses a return reason from its JSON shape.
  factory ReturnReason.fromJson(Map<String, Object?> json) =>
      _$ReturnReasonFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Reason name.
  @override
  String get name;

  /// Whether the reason is active.
  @override
  bool get active;

  /// Serializes this reason back to its JSON shape.
}
