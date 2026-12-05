part of 'client.dart';

/// Immutable configuration for [SpreeClient] (frozen contract,
/// `doc/architecture/file-ownership.md` table 2).
class SpreeConfig {
  /// Absolute HTTP(S) store origin (for example
  /// `Uri.parse('https://api.mystore.com')`). Trailing slashes are stripped;
  /// `/api/v3/store` is appended per request.
  final Uri baseUrl;

  /// Publishable storefront key, sent as `x-spree-api-key` on every request
  /// (verified: `doc/research/store-api-contract.md` section 0).
  final String publishableKey;

  /// Token provider supplying the customer JWT. Null for anonymous usage.
  /// Core never persists tokens (ADR-004).
  final AuthTokenProvider? authProvider;

  /// Retry policy: safe reads only by default (ADR-003).
  final RetryConfig retry;

  /// Contextual defaults, sent as `x-spree-locale`, `x-spree-currency`,
  /// `x-spree-country` and `x-spree-channel` (verified header names:
  /// `doc/research/store-api-contract.md` section 0). Per-request
  /// [RequestOptions] override these.
  final String? locale;
  final String? currency;
  final String? country;
  final String? channel;

  /// Optional application User-Agent sent by the HTTP transport.
  final String? userAgent;

  /// Client-side timeout applied to each request (never infinite).
  final Duration timeout;

  /// Maximum redirects followed per request.
  final int maxRedirects;

  SpreeConfig({
    required Uri baseUrl,
    required String publishableKey,
    this.authProvider,
    this.retry = const RetryConfig(),
    this.locale,
    this.currency,
    this.country,
    this.channel,
    this.userAgent,
    this.timeout = const Duration(seconds: 30),
    this.maxRedirects = 5,
  }) : baseUrl = HttpTransport.normalizeBaseUrl(baseUrl),
       publishableKey = publishableKey {
    if (publishableKey.isEmpty) {
      throw ArgumentError.value(
        publishableKey,
        'publishableKey',
        'must not be empty',
      );
    }
    if (timeout <= Duration.zero) {
      throw ArgumentError.value(timeout, 'timeout', 'must be positive');
    }
  }
}
