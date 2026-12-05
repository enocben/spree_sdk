part of 'cart.dart';

/// Owner of an address-book entry.
///
/// Source: `packages/sdk/src/types/generated/AddressOwner.ts`;
/// SPEC `store.yaml#/components/schemas/AddressOwner`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AddressOwner with _$AddressOwner {
  const AddressOwner._();

  /// Creates an address owner.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory AddressOwner({
    required String id,
    @JsonKey(unknownEnumValue: AddressOwnerType.unknown)
    required AddressOwnerType type,
    String? name,
  }) = _AddressOwner;

  /// Parses an address owner from its JSON shape.
  factory AddressOwner.fromJson(Map<String, Object?> json) =>
      _$AddressOwnerFromJson(json);

  /// Owner id.
  @override
  String get id;

  /// Owner kind (built-ins; extensions may add more).
  @override
  AddressOwnerType get type;

  /// Owner name, when reported.
  @override
  String? get name;

  /// Serializes this owner back to its JSON shape.
}
