part of 'pagination.dart';

/// Paginated collection envelope for the Spree Store API.
///
/// Verified shape (`doc/research/store-api-contract.md` section 0):
/// `{"data": [...], "meta": {page, limit, count, pages, from, to, in,
/// previous, next}}`.
///
/// Note: this differs nominally from the `meta(count/totalCount/totalPages/
/// page)` sketch in `doc/architecture/file-ownership.md` table 2, which was
/// a pre-research proposal. The field names below follow the verified
/// research contract; `totalCount` and `totalPages` are provided as
/// convenience aliases so both spellings read naturally.
class PaginatedResponse<T> {
  /// Items on this page.
  final List<T> data;

  /// Pagination metadata for the collection.
  final PaginationMeta meta;

  const PaginatedResponse({required this.data, required this.meta});

  /// Parses a paginated envelope, applying [fromJson] to each `data` entry.
  ///
  /// Throws [SpreeDecodeError] when `data` is not a list or `meta` is not
  /// a JSON object.
  factory PaginatedResponse.fromJson(
    Object? json,
    T Function(Object?) fromJson,
  ) {
    if (json is! Map) {
      throw SpreeDecodeError(
        expected: 'paginated response with data/meta',
        actual: _summarize(json),
      );
    }
    final Object? rawData = json['data'];
    if (rawData is! List) {
      throw SpreeDecodeError(
        expected: 'paginated response with data list',
        actual: _summarize(rawData),
      );
    }
    final Object? rawMeta = json['meta'];
    if (rawMeta is! Map) {
      throw SpreeDecodeError(
        expected: 'paginated response with meta object',
        actual: _summarize(rawMeta),
      );
    }
    return PaginatedResponse<T>(
      data: rawData.map(fromJson).toList(),
      meta: PaginationMeta.fromJson(
        rawMeta.map(
          (Object? key, Object? value) =>
              MapEntry<String, Object?>(key.toString(), value),
        ),
      ),
    );
  }

  static String _summarize(Object? value) {
    if (value == null) {
      return 'null';
    }
    final String text = value.toString();
    return text.length > 120 ? '${text.substring(0, 120)}…' : text;
  }
}
