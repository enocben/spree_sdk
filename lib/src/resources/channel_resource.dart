part of 'storefront_meta.dart';

/// Channel operations.
///
/// Upstream: `channel.get` (SRC 388).
class ChannelResource {
  /// Creates a channel resource bound to [SpreeClient].
  const ChannelResource(this._client);

  /// Underlying Store API client.
  final SpreeClient _client;

  /// Fetches the current channel (`GET /channel`).
  Future<Channel> get({RequestOptions? options}) async {
    final Object? json = await _client.request(
      'GET',
      '/channel',
      options: options,
    );
    return Channel.fromJson(_asMap(json));
  }
}
