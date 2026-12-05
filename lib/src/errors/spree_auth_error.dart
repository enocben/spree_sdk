part of 'http_error.dart';

/// 401/403-class failures surfaced distinctly so apps can trigger re-login
/// (ADR-003). Constructed via [SpreeHttpError.fromResponse].
class SpreeAuthError extends SpreeHttpError {
  const SpreeAuthError({
    required super.statusCode,
    required super.message,
    required super.method,
    required super.uri,
    super.code,
    super.details,
    super.rawBody,
  });
}
