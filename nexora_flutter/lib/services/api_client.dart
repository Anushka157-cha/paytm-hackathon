import 'package:flutter/foundation.dart';
import 'package:nexora_client/nexora_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

/// Wraps the generated Serverpod [Client] for the Flutter UI.
class ApiClient extends ChangeNotifier {
  ApiClient({String? host})
      : client = Client(
          host ??
              const String.fromEnvironment(
                'NEXORA_API',
                defaultValue: 'http://localhost:8080/',
              ),
        )..connectivityMonitor = FlutterConnectivityMonitor();

  final Client client;

  AuthResponse? _session;
  bool get isAuthenticated => _session != null;
  int? get userId => _session?.userId;
  String? get email => _session?.email;
  String? get displayName => _session?.displayName;

  Future<void> register(
    String email,
    String password, {
    String? displayName,
  }) async {
    final res = await client.auth.register(email, password, displayName);
    _session = res;
    await client.authenticationKeyManager?.put(res.token);
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final res = await client.auth.login(email, password);
    _session = res;
    await client.authenticationKeyManager?.put(res.token);
    notifyListeners();
  }

  void logout() {
    _session = null;
    client.authenticationKeyManager?.remove();
    notifyListeners();
  }

  Future<Wallet?> getWallet() => client.wallet.getMyWallet();

  Future<Wallet> demoTopUp(int amountCents) =>
      client.wallet.demoTopUp(amountCents);

  Future<Transaction> transfer(
    String toEmail,
    int amountCents, {
    String? description,
  }) =>
      client.wallet.transfer(toEmail, amountCents, description);

  Future<List<Transaction>> getHistory() => client.wallet.getHistory();
}
