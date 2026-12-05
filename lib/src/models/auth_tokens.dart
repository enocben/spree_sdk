part of 'auth.dart';

/// Credentials returned by `POST /auth/login` (and `POST /auth/refresh`,
/// `POST /customers`, `PATCH /password_resets/{token}`).
///
/// Source: `packages/sdk/src/types/index.ts` (`AuthTokens`);
/// SPEC `store.yaml#/components/schemas/AuthResponse`.
@Freezed(fromJson: true, toJson: true, makeCollectionsUnmodifiable: false)
abstract class AuthTokens with _$AuthTokens {
  const AuthTokens._();

  /// Creates an auth token triple.
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory AuthTokens({
    required String token,
    required String refreshToken,
    required AuthUser user,
  }) = _AuthTokens;

  /// Parses auth tokens from their JSON shape.
  factory AuthTokens.fromJson(Map<String, Object?> json) =>
      _$AuthTokensFromJson(json);

  /// JWT access token (sent as `Authorization: Bearer …`).
  @override
  String get token;

  /// Refresh token (rotated on every refresh; see contract §1).
  @override
  String get refreshToken;

  /// The authenticated customer (documented superset, see [AuthUser]).
  @override
  AuthUser get user;

  /// Serializes these tokens back to their JSON shape.
}
