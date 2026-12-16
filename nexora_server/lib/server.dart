import 'package:serverpod/serverpod.dart';

// These imports are produced by `serverpod generate`.
import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';

/// NEXORA Serverpod entry point.
/// After generate, Protocol and Endpoints come from lib/src/generated/.
Future<void> run(List<String> args) async {
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  );

  await pod.start();
}
