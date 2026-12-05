part of 'meta.dart';

/// A sales channel of the store.
///
/// Source: `packages/sdk/src/types/generated/Channel.ts`;
/// SPEC `store.yaml#/components/schemas/Channel`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class Channel with _$Channel {
  const Channel._();

  /// Creates a channel.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory Channel({
    required String id,
    required String name,
    required String code,
    required bool active,
    @JsonKey(name: 'default') required bool isDefault,
    required String storefrontAccess,
    required bool guestCheckout,
  }) = _Channel;

  /// Parses a channel from its JSON shape.
  factory Channel.fromJson(Map<String, Object?> json) =>
      _$ChannelFromJson(json);

  /// Unique identifier.
  @override
  String get id;

  /// Channel name.
  @override
  String get name;

  /// Channel code (sent as `X-Spree-Channel`).
  @override
  String get code;

  /// Whether the channel accepts traffic.
  @override
  bool get active;

  /// Whether this is the store's default channel.
  @override
  bool get isDefault;

  /// Storefront access level, as reported by the API (open string).
  @override
  String get storefrontAccess;

  /// Whether guest checkout is allowed on this channel.
  @override
  bool get guestCheckout;

  /// Serializes this channel back to its JSON shape.
}
