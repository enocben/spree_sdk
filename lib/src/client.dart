import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'auth/provider.dart';
import 'errors/decode_error.dart';
import 'errors/http_error.dart';
import 'errors/transport_error.dart';
import 'pagination.dart';
import 'transport/http_transport.dart';
import 'transport/interceptors.dart';
import 'transport/request_options.dart';
import 'transport/retry_transport.dart';
import 'transport/transport.dart';
import 'utils/query_builder.dart';
import 'utils/retry_config.dart';
part 'spree_config.dart';
part 'spree_client.dart';

/// HTTP methods supported by [SpreeClient.request].
const Set<String> _supportedMethods = <String>{
  'GET',
  'POST',
  'PUT',
  'PATCH',
  'DELETE',
  'HEAD',
  'OPTIONS',
};
