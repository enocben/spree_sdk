part of 'customer_payments.dart';

/// Saved credit cards of the authenticated customer.
class CustomerCreditCardsResource {
  /// Creates a credit-cards resource bound to [SpreeClient].
  const CustomerCreditCardsResource(this._client);

  final SpreeClient _client;

  /// Lists saved credit cards.
  ///
  /// `GET /customers/me/credit_cards` (verified: SPEC path, SRC 1144).
  Future<PaginatedResponse<CreditCard>> list({
    ListQuery? query,
    RequestOptions? options,
  }) {
    return _client.requestPaginated<CreditCard>(
      'GET',
      '/customers/me/credit_cards',
      list: query,
      options: options,
      fromJson: (Object? item) =>
          CreditCard.fromJson(item as Map<String, Object?>),
    );
  }

  /// Fetches one saved credit card by id.
  ///
  /// `GET /customers/me/credit_cards/{id}` (verified: SPEC path, SRC 1153).
  Future<CreditCard> get(String id, {RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/customers/me/credit_cards/$id',
      options: options,
    );
    return CreditCard.fromJson(json as Map<String, Object?>);
  }

  /// Deletes a saved credit card.
  ///
  /// `DELETE /customers/me/credit_cards/{id}` (verified: SPEC path,
  /// SRC 1159). Resolves on 2xx with no body.
  Future<void> delete(String id, {RequestOptions? options}) async {
    await _client.request(
      'DELETE',
      '/customers/me/credit_cards/$id',
      options: options,
    );
  }
}
