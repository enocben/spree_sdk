part of 'meta.dart';

/// A state / province of a country.
///
/// Source: `packages/sdk/src/types/generated/State.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class State with _$State {
  const State._();

  /// Creates a state.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory State({required String abbr, required String name}) = _State;

  /// Parses a state from its JSON shape.
  factory State.fromJson(Map<String, Object?> json) => _$StateFromJson(json);

  /// ISO 3166-2 subdivision code without country prefix (e.g. `CA`).
  @override
  String get abbr;

  /// State name.
  @override
  String get name;

  /// Serializes this state back to its JSON shape.
}
