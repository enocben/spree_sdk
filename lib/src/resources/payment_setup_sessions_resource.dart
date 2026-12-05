part of 'customer_payments.dart';

/// Payment setup sessions: the save-method flow against a payment gateway.
class PaymentSetupSessionsResource {
  /// Creates a payment-setup-sessions resource bound to [SpreeClient].
  const PaymentSetupSessionsResource(this._client);

  final SpreeClient _client;

  /// Creates a payment setup session.
  ///
  /// `POST /customers/me/payment_setup_sessions` (verified: SPEC path,
  /// SRC 1281). Delegates to the gateway to initialize a setup flow for
  /// saving a payment method. Never retried blindly (AGENTS.md 3.9).
  Future<PaymentSetupSession> create(
    CreatePaymentSetupSessionParams params, {
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'POST',
      '/customers/me/payment_setup_sessions',
      body: params.toJson(),
      options: options,
    );
    return PaymentSetupSession.fromJson(json as Map<String, Object?>);
  }

  /// Fetches a payment setup session by id.
  ///
  /// `GET /customers/me/payment_setup_sessions/{id}` (verified: SPEC path,
  /// SRC 1290).
  Future<PaymentSetupSession> get(String id, {RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/customers/me/payment_setup_sessions/$id',
      options: options,
    );
    return PaymentSetupSession.fromJson(json as Map<String, Object?>);
  }

  /// Completes a payment setup session, saving the payment method.
  ///
  /// `PATCH /customers/me/payment_setup_sessions/{id}/complete`
  /// (verified: SPEC path, SRC 1305). Confirms the setup with the provider.
  /// Never retried blindly (AGENTS.md 3.9).
  Future<PaymentSetupSession> complete(
    String id, {
    CompletePaymentSetupSessionParams? params,
    RequestOptions? options,
  }) async {
    final Object? json = await _client.request(
      'PATCH',
      '/customers/me/payment_setup_sessions/$id/complete',
      body: params?.toJson(),
      options: options,
    );
    return PaymentSetupSession.fromJson(json as Map<String, Object?>);
  }
}
