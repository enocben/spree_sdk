part of 'cart.dart';

/// A promotion applied to a cart or order.
///
/// Source: `packages/sdk/src/types/generated/AppliedPromotion.ts`;
/// SPEC `store.yaml#/components/schemas/AppliedPromotion`. Upstream renamed
/// the legacy `Discount` alias to this (the type of `cart.discounts` and
/// `order.discounts`).
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AppliedPromotion with _$AppliedPromotion {
  const AppliedPromotion._();

  /// Creates an applied promotion.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory AppliedPromotion({
    required String id,
    required String promotionId,
    required String name,
    String? description,
    String? code,
    String? amount,
  }) = _AppliedPromotion;

  /// Parses an applied promotion from its JSON shape.
  factory AppliedPromotion.fromJson(Map<String, Object?> json) =>
      _$AppliedPromotionFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Owning promotion id.
  @override
  String get promotionId;

  /// Promotion name.
  @override
  String get name;

  /// Promotion description, when set.
  @override
  String? get description;

  /// Redeemed code, when the promotion used one.
  @override
  String? get code;

  /// Discount amount as a negative decimal string, when reported.
  @override
  String? get amount;

  /// Serializes this promotion back to its JSON shape.
}
