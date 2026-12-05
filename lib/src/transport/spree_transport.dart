part of 'transport.dart';

/// Narrow internal transport seam (ADR-001).
///
/// The default implementation wraps `package:http`; tests inject fakes of
/// this interface (or a fake `http.Client`) for deterministic
/// request-construction tests with zero network.
abstract class SpreeTransport {
  Future<SpreeResponse> send(SpreeRequest request);
}
