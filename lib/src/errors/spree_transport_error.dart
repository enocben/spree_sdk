part of 'transport_error.dart';

/// A request failed before any HTTP response was received.
///
/// Covers DNS failures, refused connections, TLS errors and socket errors.
/// The underlying platform error is summarized in [message]; raw secrets are
/// never included because request URIs are redacted by callers.
class SpreeTransportError extends SpreeException {
  const SpreeTransportError({required super.message});

  /// Wraps an unknown transport-layer failure.
  factory SpreeTransportError.from(Object error) {
    return SpreeTransportError(
      message: 'Request failed before a response was received: $error',
    );
  }
}
