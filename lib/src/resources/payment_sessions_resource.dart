part of 'payment_sessions.dart';

/// Cart payment-session operations.
///
/// Upstream (`packages/sdk/src/store-client.ts`):
/// `carts.paymentSessions.create` (SRC 764),
/// `carts.paymentSessions.get` (SRC 774),
/// `carts.paymentSessions.update` (SRC 791),
/// `carts.paymentSessions.complete` (SRC 807).
class PaymentSessionsResource {
  /// Creates a payment-session resource bound to [SpreeClient].
  const PaymentSessionsResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Creates a payment session (`POST /carts/{id}/payment_sessions`).
  Future<PaymentSession> create(
    String cartId, {
    required CreatePaymentSessionParams params,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/carts/${Uri.encodeComponent(cartId)}/payment_sessions',
      body: params.toJson(),
      options: options,
    );
    return PaymentSession.fromJson(_asMap(json));
  }

  /// Fetches a payment session
  /// (`GET /carts/{id}/payment_sessions/{id}`).
  Future<PaymentSession> get(
    String cartId,
    String sessionId, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'GET',
      '/carts/${Uri.encodeComponent(cartId)}/payment_sessions/${Uri.encodeComponent(sessionId)}',
      options: options,
    );
    return PaymentSession.fromJson(_asMap(json));
  }

  /// Updates a payment session
  /// (`PATCH /carts/{id}/payment_sessions/{id}`).
  Future<PaymentSession> update(
    String cartId,
    String sessionId, {
    required UpdatePaymentSessionParams params,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/carts/${Uri.encodeComponent(cartId)}/payment_sessions/${Uri.encodeComponent(sessionId)}',
      body: params.toJson(),
      options: options,
    );
    return PaymentSession.fromJson(_asMap(json));
  }

  /// Completes a payment session
  /// (`PATCH /carts/{id}/payment_sessions/{id}/complete`).
  ///
  /// [params] is optional upstream (`CompletePaymentSessionParams?`,
  /// SRC 807); when omitted, no body is sent.
  Future<PaymentSession> complete(
    String cartId,
    String sessionId, {
    CompletePaymentSessionParams? params,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/carts/${Uri.encodeComponent(cartId)}/payment_sessions/${Uri.encodeComponent(sessionId)}/complete',
      body: params?.toJson(),
      options: options,
    );
    return PaymentSession.fromJson(_asMap(json));
  }
}
