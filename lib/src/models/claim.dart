part of 'params_orders.dart';

/// A customer claim on an order.
///
/// Source: `packages/sdk/src/types/generated/Claim.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Claim with _$Claim {
  const Claim._();

  /// Creates a claim.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Claim({
    required String id,
    required String number,
    @JsonKey(unknownEnumValue: ClaimStatus.unknown) required ClaimStatus status,
    ClaimResolution? resolution,
    String? orderId,
    String? reasonId,
    String? refundTotal,
    String? approvedAt,
    String? resolvedAt,
    String? deniedAt,
    String? canceledAt,
    ClaimReason? reason,
    List<ClaimLineItem>? claimLineItems,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Claim;

  /// Parses a claim from its JSON shape.
  factory Claim.fromJson(Map<String, Object?> json) => _$ClaimFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Claim number.
  @override
  String get number;

  /// Lifecycle status.
  @override
  ClaimStatus get status;

  /// Resolution, when resolved.
  @override
  ClaimResolution? get resolution;

  /// Owning order id, when reported.
  @override
  String? get orderId;

  /// Claim reason id, when set (one of the store's claim reasons).
  @override
  String? get reasonId;

  /// Refund total, decimal string, when reported.
  @override
  String? get refundTotal;

  /// Approval timestamp, when set.
  @override
  String? get approvedAt;

  /// Resolution timestamp, when set.
  @override
  String? get resolvedAt;

  /// Denial timestamp, when set.
  @override
  String? get deniedAt;

  /// Cancellation timestamp, when set.
  @override
  String? get canceledAt;

  /// Expanded reason, when requested via `expand`.
  @override
  ClaimReason? get reason;

  /// Claimed units, when present.
  @override
  List<ClaimLineItem>? get claimLineItems;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this claim back to its JSON shape.
}
