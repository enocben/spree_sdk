part of 'cart.dart';

/// A fee charged on a cart or order (handling, duty, …).
///
/// Source: `packages/sdk/src/types/generated/Fee.ts`;
/// SPEC `store.yaml#/components/schemas/Fee`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Fee with _$Fee {
  const Fee._();

  /// Creates a fee.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Fee({
    required String id,
    required String label,
    @JsonKey(unknownEnumValue: FeeKind.unknown) required FeeKind kind,
    String? lineItemId,
    String? fulfillmentId,
    String? amount,
  }) = _Fee;

  /// Parses a fee from its JSON shape.
  factory Fee.fromJson(Map<String, Object?> json) => _$FeeFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Fee label.
  @override
  String get label;

  /// What sort of charge this is. Extensions may register further kinds;
  /// unrecognized values map to [FeeKind.unknown].
  @override
  FeeKind get kind;

  /// Owning line item id, when set.
  @override
  String? get lineItemId;

  /// Owning fulfillment id, when set.
  @override
  String? get fulfillmentId;

  /// Fee amount, decimal string, when reported.
  @override
  String? get amount;

  /// Serializes this fee back to its JSON shape.
}
