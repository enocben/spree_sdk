part of 'params_orders.dart';

/// A customer return on an order.
///
/// Source: `packages/sdk/src/types/generated/Return.ts`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Return with _$Return {
  const Return._();

  /// Creates a return.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Return({
    required String id,
    required String number,
    @JsonKey(unknownEnumValue: ReturnStatus.unknown)
    required ReturnStatus status,
    String? orderId,
    String? reasonId,
    String? refundTotal,
    String? refundTaxTotal,
    String? approvedAt,
    String? receivedAt,
    String? refundedAt,
    String? canceledAt,
    ReturnReason? reason,
    List<ReturnLineItem>? returnLineItems,
    @JsonKey(includeIfNull: false) List<CustomField>? customFields,
  }) = _Return;

  /// Parses a return from its JSON shape.
  factory Return.fromJson(Map<String, Object?> json) => _$ReturnFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Return number.
  @override
  String get number;

  /// Lifecycle status.
  @override
  ReturnStatus get status;

  /// Owning order id, when reported.
  @override
  String? get orderId;

  /// Return reason id, when set (one of the store's return reasons).
  @override
  String? get reasonId;

  /// Refund total, decimal string, when reported.
  @override
  String? get refundTotal;

  /// Refund tax total, decimal string, when reported.
  @override
  String? get refundTaxTotal;

  /// Approval timestamp, when set.
  @override
  String? get approvedAt;

  /// Receipt timestamp, when set.
  @override
  String? get receivedAt;

  /// Refund timestamp, when set.
  @override
  String? get refundedAt;

  /// Cancellation timestamp, when set.
  @override
  String? get canceledAt;

  /// Expanded reason, when requested via `expand`.
  @override
  ReturnReason? get reason;

  /// Returned units, when present.
  @override
  List<ReturnLineItem>? get returnLineItems;

  /// Merchant-defined custom fields, when present.
  @override
  List<CustomField>? get customFields;

  /// Serializes this return back to its JSON shape.
}
