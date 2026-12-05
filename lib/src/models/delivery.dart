part of 'cart.dart';

/// One carrier delivery inside a fulfillment.
///
/// Source: `packages/sdk/src/types/generated/Delivery.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Delivery with _$Delivery {
  const Delivery._();

  /// Creates a delivery.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Delivery({
    required String id,
    required String trackingNumber,
    String? carrier,
    String? carrierName,
    String? service,
    @JsonKey(unknownEnumValue: DeliveryStatus.unknown)
    required DeliveryStatus status,
    String? trackingUrl,
    String? estimatedDeliveryAt,
    String? deliveredAt,
  }) = _Delivery;

  /// Parses a delivery from its JSON shape.
  factory Delivery.fromJson(Map<String, Object?> json) =>
      _$DeliveryFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Carrier tracking number.
  @override
  String get trackingNumber;

  /// Carrier code, when reported.
  @override
  String? get carrier;

  /// Carrier name, when reported.
  @override
  String? get carrierName;

  /// Service level, when reported.
  @override
  String? get service;

  /// Delivery status.
  @override
  DeliveryStatus get status;

  /// Tracking URL, when reported.
  @override
  String? get trackingUrl;

  /// Estimated delivery timestamp, when reported.
  @override
  String? get estimatedDeliveryAt;

  /// Delivery timestamp, when reported.
  @override
  String? get deliveredAt;

  /// Serializes this delivery back to its JSON shape.
}
