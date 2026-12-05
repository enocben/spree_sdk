part of 'cart.dart';

/// A single unsatisfied checkout prerequisite.
///
/// Source: inline `Cart['requirements'][number]`, aliased as
/// `CheckoutRequirement` in `packages/sdk/src/types/index.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CheckoutRequirement with _$CheckoutRequirement {
  const CheckoutRequirement._();

  /// Creates a checkout requirement.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CheckoutRequirement({
    required String step,
    required String field,
    required String code,
    required String message,
  }) = _CheckoutRequirement;

  /// Parses a requirement from its JSON shape.
  factory CheckoutRequirement.fromJson(Map<String, Object?> json) =>
      _$CheckoutRequirementFromJson(json);

  /// Checkout step the prerequisite belongs to (e.g. `address`).
  @override
  String get step;

  /// Field that still needs satisfying (e.g. `shipping_address`).
  @override
  String get field;

  /// Machine-readable code.
  @override
  String get code;

  /// Human-readable message.
  @override
  String get message;

  /// Serializes this requirement back to its JSON shape.
}
