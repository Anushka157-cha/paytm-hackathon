import 'package:flutter/foundation.dart';
import 'package:nexora_client/nexora_client.dart';
import 'package:serverpod_client/serverpod_client.dart';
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
        ),
        _authKeyProvider = _MemoryAuthKeyProvider() {
    client
      ..connectivityMonitor = FlutterConnectivityMonitor()
      ..authKeyProvider = _authKeyProvider;
  }

  final Client client;
  final _MemoryAuthKeyProvider _authKeyProvider;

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
    _authKeyProvider.setToken(res.token);
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    final res = await client.auth.login(email, password);
    _session = res;
    _authKeyProvider.setToken(res.token);
    notifyListeners();
  }

  void logout() {
    _session = null;
    _authKeyProvider.clear();
    notifyListeners();
  }

  Future<Wallet?> getWallet() => client.wallet.getMyWallet();

  Future<Wallet> demoTopUp(int amountCents) =>
      client.wallet.demoTopUp(amountCents);

  Future<TransferResult> transfer(
    String toEmail,
    int amountCents, {
    String? description,
  }) =>
      client.wallet.transfer(toEmail, amountCents, description);

  Future<List<Transaction>> getHistory() => client.wallet.getHistory(limit: 50);
}

class _MemoryAuthKeyProvider implements ClientAuthKeyProvider {
  String? _token;

  @override
  Future<String?> get authHeaderValue async {
    final token = _token;
    return token == null ? null : wrapAsBearerAuthHeaderValue(token);
  }

  void setToken(String token) => _token = token;

  void clear() => _token = null;
}
