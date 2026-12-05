part of 'params_orders.dart';

/// One ancestor on a company's path.
///
/// Source: inline `Company['ancestors'][number]` in
/// `packages/sdk/src/types/generated/Company.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class CompanyAncestor with _$CompanyAncestor {
  const CompanyAncestor._();

  /// Creates a company ancestor.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CompanyAncestor({
    required String id,
    required String name,
    required String kind,
  }) = _CompanyAncestor;

  /// Parses an ancestor from its JSON shape.
  factory CompanyAncestor.fromJson(Map<String, Object?> json) =>
      _$CompanyAncestorFromJson(json);

  /// Ancestor id.
  @override
  String get id;

  /// Ancestor name.
  @override
  String get name;

  /// Ancestor kind, kept as reported.
  @override
  String get kind;

  /// Serializes this ancestor back to its JSON shape.
}
