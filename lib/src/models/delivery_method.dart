part of 'cart.dart';

/// A delivery method available to a fulfillment.
///
/// Source: `packages/sdk/src/types/generated/DeliveryMethod.ts`;
/// SPEC `store.yaml#/components/schemas/DeliveryMethod`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class DeliveryMethod with _$DeliveryMethod {
  const DeliveryMethod._();

  /// Creates a delivery method.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory DeliveryMethod({
    required String id,
    required String name,
    String? code,
    int? estimatedTransitBusinessDaysMin,
    int? estimatedTransitBusinessDaysMax,
    required bool digital,
    required bool pickup,
    required bool pickupPoint,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _DeliveryMethod;

  /// Parses a delivery method from its JSON shape.
  factory DeliveryMethod.fromJson(Map<String, Object?> json) =>
      _$DeliveryMethodFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Method name.
  @override
  String get name;

  /// Method code, when set.
  @override
  String? get code;

  /// Minimum estimated transit business days, when reported.
  @override
  int? get estimatedTransitBusinessDaysMin;

  /// Maximum estimated transit business days, when reported.
  @override
  int? get estimatedTransitBusinessDaysMax;

  /// Whether this method delivers digitally.
  @override
  bool get digital;

  /// Whether this method is a pickup.
  @override
  bool get pickup;

  /// Whether this method delivers to a pickup point.
  @override
  bool get pickupPoint;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this method back to its JSON shape.
}
