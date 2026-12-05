part of 'taxons.dart';

/// A marketplace seller.
///
/// Source: `packages/sdk/src/types/generated/Seller.ts`;
/// SPEC `store.yaml#/components/schemas/Seller`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Seller with _$Seller {
  const Seller._();

  /// Creates a seller.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Seller({
    required String id,
    required String name,
    required String slug,
    required String about,
    required String aboutHtml,
    String? logoUrl,
    String? squareLogoUrl,
    String? coverPhotoUrl,
    @JsonKey(includeIfNull: false) List<Policy>? policies,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Seller;

  /// Parses a seller from its JSON shape.
  factory Seller.fromJson(Map<String, Object?> json) => _$SellerFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Seller name.
  @override
  String get name;

  /// URL slug (used by `sellers.get` in place of the id).
  @override
  String get slug;

  /// Plain-text presentation.
  @override
  String get about;

  /// Rendered HTML presentation.
  @override
  String get aboutHtml;

  /// Logo URL, when set.
  @override
  String? get logoUrl;

  /// Square-cropped logo URL, when set.
  @override
  String? get squareLogoUrl;

  /// Cover photo URL, when set.
  @override
  String? get coverPhotoUrl;

  /// Seller policies, when expanded.
  @override
  List<Policy>? get policies;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this seller back to its JSON shape.
}
