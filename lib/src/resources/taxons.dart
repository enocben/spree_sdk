/// Catalog taxonomy operations: categories, sellers, collections
/// (Store API).
///
/// Contracts: `doc/research/store-api-contract.md` §2
/// (`GET /categories[/{id}]`, `GET /sellers[/{id}]`,
/// `GET /collections[/{id}]`, `GET /collections/{id}/products`);
/// parity matrix row 6. Auth: publishable key only (`KEY`).
library;

import '../client.dart';
import '../models/product.dart';
import '../models/taxons.dart';
import '../pagination.dart';
import '../transport/request_options.dart';
import '../utils/query_builder.dart';
part 'categories_resource.dart';
part 'sellers_resource.dart';
part 'collections_resource.dart';

/// Casts a decoded single-resource body to its JSON object shape.
Map<String, Object?> _asMap(Object? json) {
  if (json is Map<String, Object?>) {
    return json;
  }
  if (json is Map) {
    return Map<String, Object?>.from(json);
  }
  throw StateError('Expected a JSON object but got ${json.runtimeType}.');
}

/// Joins `expand`/`fields` into query parameters shared by single-get ops.
Map<String, String> _sparseQuery({List<String>? expand, List<String>? fields}) {
  final Map<String, String> query = <String, String>{};
  if (expand != null && expand.isNotEmpty) {
    query['expand'] = expand.join(',');
  }
  if (fields != null && fields.isNotEmpty) {
    query['fields'] = fields.join(',');
  }
  return query;
}
