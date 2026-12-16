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
import 'package:nexora_client/src/protocol/protocol.dart' as _iby5bdjr;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'transaction.dart' as _iiginarz;

abstract class TransferResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TransferResult._({this.transaction, this.error});

  factory TransferResult({_iiginarz.Transaction? transaction, String? error}) =
      _TransferResultImpl;

  factory TransferResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return TransferResult(
      transaction: jsonSerialization['transaction'] == null
          ? null
          : _iby5bdjr.Protocol().deserialize<_iiginarz.Transaction>(
              jsonSerialization['transaction'],
            ),
      error: jsonSerialization['error'] as String?,
    );
  }

  _iiginarz.Transaction? transaction;

  String? error;

  /// Returns a shallow copy of this [TransferResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TransferResult copyWith({
    _iiginarz.Transaction? transaction =
        const _UndefinedTransferResult$transaction(),
    String? error,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TransferResult',
      if (transaction != null) 'transaction': transaction?.toJson(),
      if (error != null) 'error': error,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TransferResult',
      if (transaction != null) 'transaction': transaction?.toJsonForProtocol(),
      if (error != null) 'error': error,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTransferResult$transaction extends _isc.UndefinedSentinel
    implements _iiginarz.Transaction {
  const _UndefinedTransferResult$transaction();
}

class _TransferResultImpl extends TransferResult {
  _TransferResultImpl({_iiginarz.Transaction? transaction, String? error})
    : super._(transaction: transaction, error: error);

  /// Returns a shallow copy of this [TransferResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TransferResult copyWith({
    _iiginarz.Transaction? transaction =
        const _UndefinedTransferResult$transaction(),
    Object? error = _Undefined,
  }) {
    return TransferResult(
      transaction: transaction is _isc.UndefinedSentinel
          ? this.transaction?.copyWith()
          : transaction,
      error: error is String? ? error : this.error,
    );
  }
}
