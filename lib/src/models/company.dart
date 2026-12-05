part of 'params_orders.dart';

/// A B2B company node.
///
/// Source: `packages/sdk/src/types/generated/Company.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Company with _$Company {
  const Company._();

  /// Creates a company.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Company({
    required String id,
    required String name,
    required CompanyKind kind,
    required bool poNumberRequired,
    String? parentId,
    required List<CompanyAncestor> ancestors,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Company;

  /// Parses a company from its JSON shape.
  factory Company.fromJson(Map<String, Object?> json) =>
      _$CompanyFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Company name.
  @override
  String get name;

  /// Node kind.
  @override
  CompanyKind get kind;

  /// Whether purchase orders require a PO number.
  @override
  bool get poNumberRequired;

  /// Parent node id, when nested.
  @override
  String? get parentId;

  /// Ancestor path.
  @override
  List<CompanyAncestor> get ancestors;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this company back to its JSON shape.
}
