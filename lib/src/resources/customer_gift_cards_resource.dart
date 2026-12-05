part of 'customer_payments.dart';

/// Gift cards of the authenticated customer (list only).
class CustomerGiftCardsResource {
  /// Creates a gift-cards resource bound to [SpreeClient].
  const CustomerGiftCardsResource(this._client);

  final SpreeClient _client;

  /// Lists gift cards, newest first.
  ///
  /// `GET /customers/me/gift_cards` (verified: SPEC path, SRC 1174).
  /// Single-get is P2 (excluded): no SPEC item path.
  Future<PaginatedResponse<GiftCard>> list({
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<GiftCard>(
      'GET',
      '/customers/me/gift_cards',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          GiftCard.fromJson(item as Map<String, Object?>),
    );
  }
}
