part of 'params_orders.dart';

/// A claim reason of the store.
///
/// Source: `packages/sdk/src/types/generated/ClaimReason.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class ClaimReason with _$ClaimReason {
  const ClaimReason._();

  /// Creates a claim reason.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory ClaimReason({
    required String id,
    required String name,
    required bool active,
  }) = _ClaimReason;

  /// Parses a claim reason from its JSON shape.
  factory ClaimReason.fromJson(Map<String, Object?> json) =>
      _$ClaimReasonFromJson(json);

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
