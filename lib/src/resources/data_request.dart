part of 'gdpr.dart';

/// A GDPR data request.
///
/// Sources: `packages/sdk/src/types/` data-request types + SPEC
/// `store.yaml#/components/schemas/DataRequest` (shapes not pinned in the
/// research pass — see the library doc). All documented fields are
/// nullable; [raw] always retains the full server payload.
class DataRequest {
  /// Creates a data request.
  const DataRequest({
    required this.id,
    this.type,
    this.status,
    this.email,
    this.downloadUrl,
    this.createdAt,
    this.updatedAt,
    this.raw = const <String, Object?>{},
  });

  /// Parses a data request from its JSON shape. Never throws: unknown
  /// fields land in [raw].
  factory DataRequest.fromJson(Map<String, Object?> json) => DataRequest(
    id: json['id']?.toString() ?? '',
    type: json['type'] as String?,
    status: json['status'] as String?,
    email: json['email'] as String?,
    downloadUrl: (json['download_url'] ?? json['download_link']) as String?,
    createdAt: json['created_at'] as String?,
    updatedAt: json['updated_at'] as String?,
    raw: Map<String, Object?>.unmodifiable(json),
  );

  /// Unique identifier.
  final String id;

  /// Request type (server-defined; unpinned values).
  final String? type;

  /// Processing status (e.g. `awaiting_confirmation` after create).
  final String? status;

  /// Account email the request was filed for, when reported.
  final String? email;

  /// Download link, present only on the token `GET` when ready — never on
  /// the authenticated `get` (verified contract §7).
  final String? downloadUrl;

  /// Creation timestamp, as reported by the API (kept as-is).
  final String? createdAt;

  /// Update timestamp, as reported by the API (kept as-is).
  final String? updatedAt;

  /// Full server payload, unmodified.
  final Map<String, Object?> raw;

  /// Serializes this request back to its JSON shape.
  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    if (type != null) 'type': type,
    if (status != null) 'status': status,
    if (email != null) 'email': email,
    if (downloadUrl != null) 'download_url': downloadUrl,
    if (createdAt != null) 'created_at': createdAt,
    if (updatedAt != null) 'updated_at': updatedAt,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DataRequest &&
          id == other.id &&
          type == other.type &&
          status == other.status &&
          email == other.email &&
          downloadUrl == other.downloadUrl;

  @override
  int get hashCode => Object.hash(id, type, status, email, downloadUrl);
}
