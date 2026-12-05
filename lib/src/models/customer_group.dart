part of 'customer.dart';

/// A customer group the customer belongs to.
///
/// Source: `packages/sdk/src/types/generated/CustomerGroup.ts`;
/// SPEC `store.yaml#/components/schemas/CustomerGroup`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CustomerGroup with _$CustomerGroup {
  const CustomerGroup._();

  /// Creates a customer group.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CustomerGroup({required String id, required String name}) =
      _CustomerGroup;

  /// Parses a customer group from its JSON shape.
  factory CustomerGroup.fromJson(Map<String, Object?> json) =>
      _$CustomerGroupFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Group name.
  @override
  String get name;

  /// Serializes this group back to its JSON shape.
}
