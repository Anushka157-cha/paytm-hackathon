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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_server/serverpod_auth_server.dart' as _i1n3uhu0;
import '../endpoints/auth_endpoint.dart' as _iyggisn2;
import '../endpoints/wallet_endpoint.dart' as _iid0rsw0;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth'] = _i1n3uhu0.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'auth': _iyggisn2.AuthEndpoint()..initialize(server, 'auth', null),
      'wallet': _iid0rsw0.WalletEndpoint()..initialize(server, 'wallet', null),
    };
    connectors['auth'] = _is.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'register': _is.MethodConnector(
          name: 'register',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['auth'] as _iyggisn2.AuthEndpoint).register(
                session,
                params['email'],
                params['password'],
                params['displayName'],
              ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['auth'] as _iyggisn2.AuthEndpoint).login(
                session,
                params['email'],
                params['password'],
              ),
        ),
      },
    );
    connectors['wallet'] = _is.EndpointConnector(
      name: 'wallet',
      endpoint: endpoints['wallet']!,
      methodConnectors: {
        'createWallet': _is.MethodConnector(
          name: 'createWallet',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).createWallet(
                session,
              ),
        ),
        'demoTopUp': _is.MethodConnector(
          name: 'demoTopUp',
          params: {
            'amountCents': _is.ParameterDescription(
              name: 'amountCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).demoTopUp(
                session,
                params['amountCents'],
              ),
        ),
        'transfer': _is.MethodConnector(
          name: 'transfer',
          params: {
            'toEmail': _is.ParameterDescription(
              name: 'toEmail',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'amountCents': _is.ParameterDescription(
              name: 'amountCents',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).transfer(
                session,
                params['toEmail'],
                params['amountCents'],
                params['description'],
              ),
        ),
        'getMyWallet': _is.MethodConnector(
          name: 'getMyWallet',
          params: {},
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).getMyWallet(
                session,
              ),
        ),
        'getHistory': _is.MethodConnector(
          name: 'getHistory',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['wallet'] as _iid0rsw0.WalletEndpoint).getHistory(
                session,
                limit: params['limit'],
              ),
        ),
      },
    );
  }
}
