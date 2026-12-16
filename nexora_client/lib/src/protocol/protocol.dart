/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:nexora_client/src/protocol/transaction.dart' as _i3cbdt9f;
import 'package:serverpod_auth_client/serverpod_auth_client.dart' as _i312scxx;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'auth_response.dart' as _iuyz7l8a;
import 'transaction.dart' as _iiginarz;
import 'transfer_result.dart' as _i1yn304v;
import 'user_profile.dart' as _ir2mn8w1;
import 'wallet.dart' as _intrlxje;
export 'auth_response.dart';
export 'transaction.dart';
export 'transfer_result.dart';
export 'user_profile.dart';
export 'wallet.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iuyz7l8a.AuthResponse>,
          _isc.getType<_iiginarz.Transaction>,
          _isc.getType<_i1yn304v.TransferResult>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_intrlxje.Wallet>,
          _isc.getType<_iuyz7l8a.AuthResponse?>,
          _isc.getType<_iiginarz.Transaction?>,
          _isc.getType<_i1yn304v.TransferResult?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_intrlxje.Wallet?>,
          _isc.getType<List<_i3cbdt9f.Transaction>>,
        ],
        modules: const [_i312scxx.Protocol.new],
        classNames: const [
          'AuthResponse',
          'Transaction',
          'TransferResult',
          'UserProfile',
          'Wallet',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iuyz7l8a.AuthResponse) {
      return _iuyz7l8a.AuthResponse.fromJson(data) as T;
    }
    if (t == _iiginarz.Transaction) {
      return _iiginarz.Transaction.fromJson(data) as T;
    }
    if (t == _i1yn304v.TransferResult) {
      return _i1yn304v.TransferResult.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _intrlxje.Wallet) {
      return _intrlxje.Wallet.fromJson(data) as T;
    }
    if (t == _isc.getType<_iuyz7l8a.AuthResponse?>()) {
      return (data != null ? _iuyz7l8a.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiginarz.Transaction?>()) {
      return (data != null ? _iiginarz.Transaction.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1yn304v.TransferResult?>()) {
      return (data != null ? _i1yn304v.TransferResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_intrlxje.Wallet?>()) {
      return (data != null ? _intrlxje.Wallet.fromJson(data) : null) as T;
    }
    if (t == List<_i3cbdt9f.Transaction>) {
      return (data as List)
              .map((e) => deserialize<_i3cbdt9f.Transaction>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iuyz7l8a.AuthResponse => 'AuthResponse',
      _iiginarz.Transaction => 'Transaction',
      _i1yn304v.TransferResult => 'TransferResult',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _intrlxje.Wallet => 'Wallet',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('nexora.', '');
    }

    switch (data) {
      case _iuyz7l8a.AuthResponse():
        return 'AuthResponse';
      case _iiginarz.Transaction():
        return 'Transaction';
      case _i1yn304v.TransferResult():
        return 'TransferResult';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _intrlxje.Wallet():
        return 'Wallet';
    }
    className = _i312scxx.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod_auth.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_iuyz7l8a.AuthResponse>(data['data']);
    }
    if (dataClassName == 'Transaction') {
      return deserialize<_iiginarz.Transaction>(data['data']);
    }
    if (dataClassName == 'TransferResult') {
      return deserialize<_i1yn304v.TransferResult>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'Wallet') {
      return deserialize<_intrlxje.Wallet>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth.')) {
      return _i312scxx.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(15),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _i312scxx.Protocol().registerHostProtocol('nexora', this);
  }

  @override
  String getModuleName() => 'nexora';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i312scxx.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
