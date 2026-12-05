part of 'product.dart';

/// Fallback carrier for a filter with an unrecognized `type`.
///
/// Keeps the raw payload so forward-compatible facets are not lost; see the
/// unknown-enum rule (ADR-002).
@Freezed(fromJson: false, toJson: false, makeCollectionsUnmodifiable: false)
abstract class ProductFilterUnknown extends ProductFilter
    with _$ProductFilterUnknown {
  const ProductFilterUnknown._() : super();

  /// Creates an unknown-filter carrier.
  const factory ProductFilterUnknown({
    required String id,
    required Map<String, Object?> raw,
  }) = _ProductFilterUnknown;

  /// Parses an unknown filter, keeping the raw payload.
  factory ProductFilterUnknown.fromJson(Map<String, Object?> json) =>
      ProductFilterUnknown(
        id: json['id'] as String? ?? '',
        raw: Map<String, Object?>.unmodifiable(json),
      );

  /// Facet id, when present.
  @override
  String get id;

  /// The raw filter payload.
  @override
  Map<String, Object?> get raw;
  @override
  Map<String, Object?> toJson() => Map<String, Object?>.of(raw);
}
