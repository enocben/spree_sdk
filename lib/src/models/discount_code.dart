part of 'cart.dart';

/// A discount-code record: code, kind, value and applied amount.
///
/// Mirrors the SPEC `Discount` schema (which carries `code`, `value` and
/// decimal-string `amount`) and the `{code}` apply/remove payloads of
/// `POST/DELETE /carts/{id}/discount_codes` (contract §4, `SRC 672/683`).
/// Sources: `packages/sdk/src/types/generated/Discount.ts`;
/// SPEC `store.yaml#/components/schemas/Discount`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class DiscountCode with _$DiscountCode {
  const DiscountCode._();

  /// Creates a discount-code record.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory DiscountCode({
    @Default('') String id,
    @Default('') String label,
    @JsonKey(
      unknownEnumValue: DiscountKind.unknown,
      defaultValue: DiscountKind.unknown,
    )
    @Default(DiscountKind.unknown)
    DiscountKind kind,
    String? code,
    String? valueType,
    String? value,
    String? promotionId,
    String? lineItemId,
    String? fulfillmentId,
    String? amount,
  }) = _DiscountCode;

  /// Parses a discount-code record from its JSON shape.
  ///
  /// Also accepts the minimal `{code}` apply payload shape: absent `id`,
  /// `label` and `kind` fall back to `''` and [DiscountKind.unknown].
  factory DiscountCode.fromJson(Map<String, Object?> json) =>
      _$DiscountCodeFromJson(json);

  /// Unique identifier (absent in `{code}` apply payloads).
  @override
  String get id;

  /// Discount label (absent in `{code}` apply payloads).
  @override
  String get label;

  /// Discount origin: promotion rule or manual adjustment.
  @override
  DiscountKind get kind;

  /// The redeemed code, when reported.
  @override
  String? get code;

  /// Value type, when reported (open string).
  @override
  String? get valueType;

  /// Value, decimal string, when reported.
  @override
  String? get value;

  /// Owning promotion id, when reported.
  @override
  String? get promotionId;

  /// Owning line item id, when set.
  @override
  String? get lineItemId;

  /// Owning fulfillment id, when set.
  @override
  String? get fulfillmentId;

  /// Applied amount, decimal string, when reported.
  @override
  String? get amount;

  /// Serializes this record back to its JSON shape.
}
