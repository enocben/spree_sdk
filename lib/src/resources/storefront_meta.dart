/// Storefront reference-data operations: countries, currencies, locales,
/// channel, store, policies, markets (Store API).
///
/// Contracts: `doc/research/store-api-contract.md` §3
/// (`GET /countries[/{iso}]`, `GET /currencies`, `GET /locales`,
/// `GET /channel`, `GET /store`, `GET /policies[/{id}]`,
/// `GET /markets[/{id}]`, `GET /markets/resolve`,
/// `GET /markets/{id}/countries[/{id}]`); parity matrix row 7.
/// Auth: publishable key only (`KEY`).
library;

import '../client.dart';
import '../models/meta.dart';
import '../transport/request_options.dart';
part 'countries_resource.dart';
part 'currencies_resource.dart';
part 'locales_resource.dart';
part 'channel_resource.dart';
part 'store_resource.dart';
part 'policies_resource.dart';
part 'markets_resource.dart';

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

/// Extracts the `data` list of a non-paginated `ListResponse` envelope
/// (`{"data": [...]}`; verified contract §0).
List<T> _dataList<T>(Object? json, T Function(Map<String, Object?>) parse) {
  final Map<String, Object?> map = _asMap(json);
  final Object? data = map['data'];
  if (data is! List) {
    throw StateError('Expected a list response with a data list.');
  }
  return data.map((Object? e) {
    if (e is Map<String, Object?>) {
      return parse(e);
    }
    if (e is Map) {
      return parse(Map<String, Object?>.from(e));
    }
    throw StateError('Expected a JSON object in the data list.');
  }).toList();
}
