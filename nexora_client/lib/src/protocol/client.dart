/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;

import 'package:http/http.dart' as _i85jenna;
import 'package:nexora_client/src/protocol/auth_response.dart' as _itia31kf;
import 'package:nexora_client/src/protocol/transaction.dart' as _i3cbdt9f;
import 'package:nexora_client/src/protocol/transfer_result.dart' as _ien4m5nn;
import 'package:nexora_client/src/protocol/wallet.dart' as _iiuzzt4m;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i312scxx;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'protocol.dart' as _il2as5qe;

/// Email/password register + login for the NEXORA MVP.
/// Prefer serverpod_auth modules for production social/email flows.
/// {@category Endpoint}
class EndpointAuth extends _isc.EndpointRef {
  EndpointAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Register: create profile, credentials, empty wallet. Returns AuthResponse.
  _ida.Future<_itia31kf.AuthResponse> register(
    String email,
    String password,
    String? displayName,
  ) => caller.callServerEndpoint<_itia31kf.AuthResponse>('auth', 'register', {
    'email': email,
    'password': password,
    'displayName': displayName,
  });

  /// Login and attach AuthenticationInfo to the session.
  _ida.Future<_itia31kf.AuthResponse> login(String email, String password) =>
      caller.callServerEndpoint<_itia31kf.AuthResponse>('auth', 'login', {
        'email': email,
        'password': password,
      });
}

/// Wallet ops: create, demo top-up, atomic transfer, history.
/// Balance changes always run inside session.db.transaction.
/// {@category Endpoint}
class EndpointWallet extends _isc.EndpointRef {
  EndpointWallet(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'wallet';

  /// Idempotent wallet create for the signed-in user.
  _ida.Future<_iiuzzt4m.Wallet> createWallet() =>
      caller.callServerEndpoint<_iiuzzt4m.Wallet>('wallet', 'createWallet', {});

  /// Demo top-up (testing only). Amount in cents, max 1_000_000.
  _ida.Future<_iiuzzt4m.Wallet> demoTopUp(int amountCents) =>
      caller.callServerEndpoint<_iiuzzt4m.Wallet>('wallet', 'demoTopUp', {
        'amountCents': amountCents,
      });

  /// Atomic transfer by recipient email.
  _ida.Future<_ien4m5nn.TransferResult> transfer(
    String toEmail,
    int amountCents,
    String? description,
  ) => caller.callServerEndpoint<_ien4m5nn.TransferResult>(
    'wallet',
    'transfer',
    {
      'toEmail': toEmail,
      'amountCents': amountCents,
      'description': description,
    },
  );

  /// Current user's wallet, or null if missing.
  _ida.Future<_iiuzzt4m.Wallet?> getMyWallet() =>
      caller.callServerEndpoint<_iiuzzt4m.Wallet?>('wallet', 'getMyWallet', {});

  /// History (sent + received), newest first.
  _ida.Future<List<_i3cbdt9f.Transaction>> getHistory({required int limit}) =>
      caller.callServerEndpoint<List<_i3cbdt9f.Transaction>>(
        'wallet',
        'getHistory',
        {'limit': limit},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _i312scxx.Caller auth = _i312scxx.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAuth auth = EndpointAuth(this);

  late final EndpointWallet wallet = EndpointWallet(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'auth': auth,
    'wallet': wallet,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'auth': modules.auth,
  };
}
