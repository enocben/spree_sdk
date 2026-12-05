part of 'pagination.dart';

/// Pagination metadata for a collection response.
///
/// The `in`, `previous` and `next` entries keep their raw server values in
/// [raw] (their exact types are not pinned by the verified contract); the
/// commonly used numeric entries are parsed into typed fields.
class PaginationMeta {
  /// Current page number.
  final int? page;

  /// Requested page size.
  final int? limit;

  /// Total number of matching items across all pages.
  ///
  /// Not the number of items on the current page — verified live
  /// 2026-12-05: a request with `limit=2` returned `count: 37`,
  /// `pages: 19`, `from: 1`, `to: 2`. Items on the current page is
  /// `PaginatedResponse.data.length`.
  final int? count;

  /// Total number of pages.
  final int? pages;

  /// 1-based index of the first item on this page.
  final int? from;

  /// 1-based index of the last item on this page.
  final int? to;

  /// Previous page indicator as sent by the server (raw value in [raw]).
  final int? previous;

  /// Next page indicator as sent by the server (raw value in [raw]).
  final int? next;

  /// Unmodified meta map as sent by the server, including `in`.
  final Map<String, Object?> raw;

  const PaginationMeta({
    this.page,
    this.limit,
    this.count,
    this.pages,
    this.from,
    this.to,
    this.previous,
    this.next,
    this.raw = const <String, Object?>{},
  });

  /// Alias matching the architecture sketch spelling.
  ///
  /// Same total-across-pages semantics as [count].
  int? get totalCount => count;

  /// Alias matching the architecture sketch spelling.
  int? get totalPages => pages;

  /// Parses a meta object. Never throws: unparseable entries become null
  /// while [raw] always retains the original map.
  factory PaginationMeta.fromJson(Map<String, Object?> json) {
    return PaginationMeta(
      page: _asInt(json['page']),
      limit: _asInt(json['limit']),
      count: _asInt(json['count']),
      pages: _asInt(json['pages']),
      from: _asInt(json['from']),
      to: _asInt(json['to']),
      previous: _asInt(json['previous']),
      next: _asInt(json['next']),
      raw: Map<String, Object?>.unmodifiable(json),
    );
  }

  static int? _asInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }
}
