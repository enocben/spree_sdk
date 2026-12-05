part of 'payment_sessions.dart';

/// A provider-delegated payment session (e.g. Stripe).
///
/// The exact response shape is not pinned by the research pass
/// (open-questions.md Q7: `CreatePaymentSessionParams` and friends carry
/// no extracted field lists), so the raw payload is retained and only the
/// commonly reported entries get typed accessors. Unknown entries are
/// never dropped — read them from [raw].
class PaymentSession {
  /// Creates a payment session from its decoded JSON shape.
  PaymentSession.fromJson(Map<String, Object?> json)
    : raw = Map<String, Object?>.unmodifiable(json);

  /// The raw server payload.
  final Map<String, Object?> raw;

  /// Session id, when reported.
  String? get id => raw['id'] as String?;

  /// Session status, when reported (`unknown` fallback included).
  PaymentSessionStatus? get status {
    final Object? value = raw['status'];
    if (value == null) {
      return null;
    }
    return PaymentSessionStatus.fromJson(value);
  }

  /// Session amount as a decimal string.
  String? get amount => raw['amount'] as String?;

  /// Session currency code.
  String? get currency => raw['currency'] as String?;

  /// Provider-specific data returned for a client SDK.
  Map<String, Object?>? get externalData {
    final Object? value = raw['external_data'];
    if (value is Map) {
      return Map<String, Object?>.unmodifiable(
        Map<String, Object?>.from(value),
      );
    }
    return null;
  }

  /// Serializes this session back to its JSON shape.
  Map<String, Object?> toJson() => Map<String, Object?>.from(raw);
}
