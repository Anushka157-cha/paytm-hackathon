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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// NEXORA ledger entry — transfers and top-ups
abstract class Transaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Transaction._({
    this.id,
    this.fromWalletId,
    required this.toWalletId,
    required this.amountCents,
    required this.type,
    this.description,
    DateTime? createdAt,
    String? status,
  }) : createdAt = createdAt ?? DateTime.now(),
       status = status ?? 'completed';

  factory Transaction({
    int? id,
    int? fromWalletId,
    required int toWalletId,
    required int amountCents,
    required String type,
    String? description,
    DateTime? createdAt,
    String? status,
  }) = _TransactionImpl;

  factory Transaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return Transaction(
      id: jsonSerialization['id'] as int?,
      fromWalletId: jsonSerialization['fromWalletId'] as int?,
      toWalletId: jsonSerialization['toWalletId'] as int,
      amountCents: jsonSerialization['amountCents'] as int,
      type: jsonSerialization['type'] as String,
      description: jsonSerialization['description'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      status: jsonSerialization['status'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int? fromWalletId;

  int toWalletId;

  int amountCents;

  String type;

  String? description;

  DateTime createdAt;

  String status;

  /// Returns a shallow copy of this [Transaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Transaction copyWith({
    int? id,
    int? fromWalletId,
    int? toWalletId,
    int? amountCents,
    String? type,
    String? description,
    DateTime? createdAt,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Transaction',
      if (id != null) 'id': id,
      if (fromWalletId != null) 'fromWalletId': fromWalletId,
      'toWalletId': toWalletId,
      'amountCents': amountCents,
      'type': type,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Transaction',
      if (id != null) 'id': id,
      if (fromWalletId != null) 'fromWalletId': fromWalletId,
      'toWalletId': toWalletId,
      'amountCents': amountCents,
      'type': type,
      if (description != null) 'description': description,
      'createdAt': createdAt.toJson(),
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TransactionImpl extends Transaction {
  _TransactionImpl({
    int? id,
    int? fromWalletId,
    required int toWalletId,
    required int amountCents,
    required String type,
    String? description,
    DateTime? createdAt,
    String? status,
  }) : super._(
         id: id,
         fromWalletId: fromWalletId,
         toWalletId: toWalletId,
         amountCents: amountCents,
         type: type,
         description: description,
         createdAt: createdAt,
         status: status,
       );

  /// Returns a shallow copy of this [Transaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Transaction copyWith({
    Object? id = _Undefined,
    Object? fromWalletId = _Undefined,
    int? toWalletId,
    int? amountCents,
    String? type,
    Object? description = _Undefined,
    DateTime? createdAt,
    String? status,
  }) {
    return Transaction(
      id: id is int? ? id : this.id,
      fromWalletId: fromWalletId is int? ? fromWalletId : this.fromWalletId,
      toWalletId: toWalletId ?? this.toWalletId,
      amountCents: amountCents ?? this.amountCents,
      type: type ?? this.type,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }
}
