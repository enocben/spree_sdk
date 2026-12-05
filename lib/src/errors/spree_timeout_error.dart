part of 'transport_error.dart';

/// A request exceeded the configured client-side timeout.
///
/// Timeouts are always configured (never infinite by default); see ADR-003.
class SpreeTimeoutError extends SpreeTransportError {
  /// The timeout that was exceeded.
  final Duration timeout;

  SpreeTimeoutError(this.timeout)
    : super(message: 'Request timed out after ${timeout.inMilliseconds}ms');
}
