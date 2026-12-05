part of 'cart.dart';

/// Freight summary of a delivery rate (carton/pallet shipping).
///
/// Source: `packages/sdk/src/types/generated/FreightSummary.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class FreightSummary with _$FreightSummary {
  const FreightSummary._();

  /// Creates a freight summary.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory FreightSummary({
    required int totalUnits,
    required int totalCartons,
    int? totalPallets,
    required String totalVolume,
    required String totalWeight,
    required bool complete,
  }) = _FreightSummary;

  /// Parses a freight summary from its JSON shape.
  factory FreightSummary.fromJson(Map<String, Object?> json) =>
      _$FreightSummaryFromJson(json);

  /// Total units.
  @override
  int get totalUnits;

  /// Total cartons.
  @override
  int get totalCartons;

  /// Total pallets, when reported.
  @override
  int? get totalPallets;

  /// Total volume, as reported by the API (kept as-is).
  @override
  String get totalVolume;

  /// Total weight, as reported by the API (kept as-is).
  @override
  String get totalWeight;

  /// Whether the summary is complete.
  @override
  bool get complete;

  /// Serializes this summary back to its JSON shape.
}
