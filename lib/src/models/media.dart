part of 'product.dart';

/// Media attached to a product or variant.
///
/// Source: `packages/sdk/src/types/generated/Media.ts`;
/// SPEC `store.yaml#/components/schemas/Media`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Media with _$Media {
  const Media._();

  /// Creates a media attachment.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Media({
    required String id,
    String? productId,
    required List<String> variantIds,
    required int position,
    String? alt,
    @JsonKey(unknownEnumValue: MediaType.unknown) required MediaType mediaType,
    String? externalVideoUrl,
    double? focalPointX,
    double? focalPointY,
    String? videoProvider,
    String? videoEmbedUrl,
    String? videoUrl,
    String? posterUrl,
    String? originalUrl,
    String? miniUrl,
    String? smallUrl,
    String? mediumUrl,
    String? largeUrl,
    String? xlargeUrl,
    String? ogImageUrl,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Media;

  /// Parses media from its JSON shape.
  factory Media.fromJson(Map<String, Object?> json) => _$MediaFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning product id, when reported.
  @override
  String? get productId;

  /// Ids of the variants this media belongs to.
  @override
  List<String> get variantIds;

  /// Sort position.
  @override
  int get position;

  /// Alt text, when set.
  @override
  String? get alt;

  /// Media kind.
  @override
  MediaType get mediaType;

  /// External video URL, for `externalVideo` media.
  @override
  String? get externalVideoUrl;

  /// Horizontal focal point, when set.
  @override
  double? get focalPointX;

  /// Vertical focal point, when set.
  @override
  double? get focalPointY;

  /// Video provider name, when reported.
  @override
  String? get videoProvider;

  /// Embeddable video URL, when reported.
  @override
  String? get videoEmbedUrl;

  /// Video file URL, when reported.
  @override
  String? get videoUrl;

  /// Poster image URL, when reported.
  @override
  String? get posterUrl;

  /// Original image URL, when reported.
  @override
  String? get originalUrl;

  /// Mini rendition URL, when reported.
  @override
  String? get miniUrl;

  /// Small rendition URL, when reported.
  @override
  String? get smallUrl;

  /// Medium rendition URL, when reported.
  @override
  String? get mediumUrl;

  /// Large rendition URL, when reported.
  @override
  String? get largeUrl;

  /// Extra-large rendition URL, when reported.
  @override
  String? get xlargeUrl;

  /// Open-graph image URL, when reported.
  @override
  String? get ogImageUrl;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this media back to its JSON shape.
}
