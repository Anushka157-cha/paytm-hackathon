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
import 'package:serverpod/serverpod.dart' as _is;

/// Password credentials — serverOnly (never sent to client)
abstract class Credential
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Credential._({
    this.id,
    required this.userId,
    required this.email,
    required this.passwordHash,
    required this.salt,
  });

  factory Credential({
    int? id,
    required int userId,
    required String email,
    required String passwordHash,
    required String salt,
  }) = _CredentialImpl;

  factory Credential.fromJson(Map<String, dynamic> jsonSerialization) {
    return Credential(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      email: jsonSerialization['email'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      salt: jsonSerialization['salt'] as String,
    );
  }

  static final t = CredentialTable();

  static const db = CredentialRepository._();

  @override
  int? id;

  int userId;

  String email;

  String passwordHash;

  String salt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Credential]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Credential copyWith({
    int? id,
    int? userId,
    String? email,
    String? passwordHash,
    String? salt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Credential',
      if (id != null) 'id': id,
      'userId': userId,
      'email': email,
      'passwordHash': passwordHash,
      'salt': salt,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static CredentialInclude include() {
    return CredentialInclude._();
  }

  static CredentialIncludeList includeList({
    _is.WhereExpressionBuilder<CredentialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    CredentialInclude? include,
  }) {
    return CredentialIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CredentialImpl extends Credential {
  _CredentialImpl({
    int? id,
    required int userId,
    required String email,
    required String passwordHash,
    required String salt,
  }) : super._(
         id: id,
         userId: userId,
         email: email,
         passwordHash: passwordHash,
         salt: salt,
       );

  /// Returns a shallow copy of this [Credential]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Credential copyWith({
    Object? id = _Undefined,
    int? userId,
    String? email,
    String? passwordHash,
    String? salt,
  }) {
    return Credential(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
    );
  }
}

class CredentialUpdateTable extends _is.UpdateTable<CredentialTable> {
  CredentialUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) =>
      _is.ColumnValue(table.userId, value);

  _is.ColumnValue<String, String> email(String value) =>
      _is.ColumnValue(table.email, value);

  _is.ColumnValue<String, String> passwordHash(String value) =>
      _is.ColumnValue(table.passwordHash, value);

  _is.ColumnValue<String, String> salt(String value) =>
      _is.ColumnValue(table.salt, value);
}

class CredentialTable extends _is.Table<int?> {
  CredentialTable({super.tableRelation}) : super(tableName: 'credential') {
    updateTable = CredentialUpdateTable(this);
    userId = _is.ColumnInt('userId', this);
    email = _is.ColumnString('email', this);
    passwordHash = _is.ColumnString('passwordHash', this);
    salt = _is.ColumnString('salt', this);
  }

  late final CredentialUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString email;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnString salt;

  @override
  List<_is.Column> get columns => [id, userId, email, passwordHash, salt];
}

class CredentialInclude extends _is.IncludeObject {
  CredentialInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Credential.t;
}

class CredentialIncludeList extends _is.IncludeList {
  CredentialIncludeList._({
    _is.WhereExpressionBuilder<CredentialTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Credential.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Credential.t;
}

class CredentialRepository {
  const CredentialRepository._();

  /// Returns a list of [Credential]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Credential>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CredentialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Credential>(
      where: where?.call(Credential.t),
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Credential]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `Credential.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<Credential>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CredentialTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Credential>(
      where: where?.call(Credential.t),
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Credential] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Credential?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CredentialTable>? where,
    int? offset,
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Credential>(
      where: where?.call(Credential.t),
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Credential] by its [id] or null if no such row exists.
  Future<Credential?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Credential>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Credential]s in the list and returns the inserted rows.
  ///
  /// The returned [Credential]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Credential>> insert(
    _is.DatabaseSession session,
    List<Credential> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Credential>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Credential] and returns the inserted row.
  ///
  /// The returned [Credential] will have its `id` field set.
  Future<Credential> insertRow(
    _is.DatabaseSession session,
    Credential row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Credential>(row, transaction: transaction);
  }

  /// Upserts all [Credential]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [Credential]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Credential>> upsert(
    _is.DatabaseSession session,
    List<Credential> rows, {
    required _is.ColumnSelections<CredentialTable> conflictColumns,
    _is.ColumnSelections<CredentialTable>? updateColumns,
    _is.WhereExpressionBuilder<CredentialTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Credential>(
      rows,
      conflictColumns: conflictColumns(Credential.t),
      updateColumns: updateColumns?.call(Credential.t),
      updateWhere: updateWhere?.call(Credential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Credential] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [Credential] will have its `id` field set.
  Future<Credential?> upsertRow(
    _is.DatabaseSession session,
    Credential row, {
    required _is.ColumnSelections<CredentialTable> conflictColumns,
    _is.ColumnSelections<CredentialTable>? updateColumns,
    _is.WhereExpressionBuilder<CredentialTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Credential>(
      row,
      conflictColumns: conflictColumns(Credential.t),
      updateColumns: updateColumns?.call(Credential.t),
      updateWhere: updateWhere?.call(Credential.t),
      transaction: transaction,
    );
  }

  /// Updates all [Credential]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Credential>> update(
    _is.DatabaseSession session,
    List<Credential> rows, {
    _is.ColumnSelections<CredentialTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Credential>(
      rows,
      columns: columns?.call(Credential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Credential]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Credential> updateRow(
    _is.DatabaseSession session,
    Credential row, {
    _is.ColumnSelections<CredentialTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Credential>(
      row,
      columns: columns?.call(Credential.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Credential] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Credential?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CredentialUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Credential>(
      id,
      columnValues: columnValues(Credential.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Credential]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Credential>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CredentialUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CredentialTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Credential>(
      columnValues: columnValues(Credential.t.updateTable),
      where: where(Credential.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Credential]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Credential>> delete(
    _is.DatabaseSession session,
    List<Credential> rows, {
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Credential>(
      rows,
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Credential].
  Future<Credential> deleteRow(
    _is.DatabaseSession session,
    Credential row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Credential>(row, transaction: transaction);
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Credential>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CredentialTable> where,
    _is.OrderByBuilder<CredentialTable>? orderBy,
    _is.OrderByListBuilder<CredentialTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Credential>(
      where: where(Credential.t),
      orderBy: orderBy?.call(Credential.t),
      orderByList: orderByList?.call(Credential.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CredentialTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Credential>(
      where: where?.call(Credential.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Credential] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CredentialTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Credential>(
      where: where(Credential.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
