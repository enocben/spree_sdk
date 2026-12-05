part of 'transport.dart';

/// Internal HTTP response value type.
class SpreeResponse {
  /// HTTP status code.
  final int statusCode;

  /// Response headers with lower-cased names.
  final Map<String, String> headers;

  /// Raw response body bytes.
  final List<int> bodyBytes;

  /// Final request URI (after redirects), for error diagnostics.
  final Uri? requestUri;

  const SpreeResponse({
    required this.statusCode,
    this.headers = const <String, String>{},
    this.bodyBytes = const <int>[],
    this.requestUri,
  });

  /// Body decoded as UTF-8, tolerating malformed sequences.
  String get bodyText => utf8.decode(bodyBytes, allowMalformed: true);
}
