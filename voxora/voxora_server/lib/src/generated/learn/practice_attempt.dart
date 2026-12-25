/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:voxora_server/src/generated/protocol.dart' as _itgba66e;
import '../learn/lesson_key.dart' as _iqozwg7f;

abstract class PracticeAttempt
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PracticeAttempt._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.lessonKey,
    required this.durationSeconds,
    required this.completed,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory PracticeAttempt({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _iqozwg7f.LessonKey lessonKey,
    required double durationSeconds,
    required bool completed,
    DateTime? createdAt,
  }) = _PracticeAttemptImpl;

  factory PracticeAttempt.fromJson(Map<String, dynamic> jsonSerialization) {
    return PracticeAttempt(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _itgba66e.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      lessonKey: _iqozwg7f.LessonKey.fromJson(
        (jsonSerialization['lessonKey'] as String),
      ),
      durationSeconds: (jsonSerialization['durationSeconds'] as num).toDouble(),
      completed: _is.BoolJsonExtension.fromJson(jsonSerialization['completed']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PracticeAttemptTable();

  static const db = PracticeAttemptRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  /// Owner of this row.
  _iacs.AuthUser? authUser;

  _iqozwg7f.LessonKey lessonKey;

  double durationSeconds;

  bool completed;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PracticeAttempt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PracticeAttempt copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedPracticeAttempt$authUser(),
    _iqozwg7f.LessonKey? lessonKey,
    double? durationSeconds,
    bool? completed,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PracticeAttempt',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'lessonKey': lessonKey.toJson(),
      'durationSeconds': durationSeconds,
      'completed': completed,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PracticeAttempt',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'lessonKey': lessonKey.toJson(),
      'durationSeconds': durationSeconds,
      'completed': completed,
      'createdAt': createdAt.toJson(),
    };
  }

  static PracticeAttemptInclude include({_iacs.AuthUserInclude? authUser}) {
    return PracticeAttemptInclude._(authUser: authUser);
  }

  static PracticeAttemptIncludeList includeList({
    _is.WhereExpressionBuilder<PracticeAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    PracticeAttemptInclude? include,
  }) {
    return PracticeAttemptIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPracticeAttempt$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedPracticeAttempt$authUser();
}

class _PracticeAttemptImpl extends PracticeAttempt {
  _PracticeAttemptImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _iqozwg7f.LessonKey lessonKey,
    required double durationSeconds,
    required bool completed,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         lessonKey: lessonKey,
         durationSeconds: durationSeconds,
         completed: completed,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PracticeAttempt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PracticeAttempt copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedPracticeAttempt$authUser(),
    _iqozwg7f.LessonKey? lessonKey,
    double? durationSeconds,
    bool? completed,
    DateTime? createdAt,
  }) {
    return PracticeAttempt(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      lessonKey: lessonKey ?? this.lessonKey,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PracticeAttemptUpdateTable extends _is.UpdateTable<PracticeAttemptTable> {
  PracticeAttemptUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_iqozwg7f.LessonKey, _iqozwg7f.LessonKey> lessonKey(
    _iqozwg7f.LessonKey value,
  ) => _is.ColumnValue(
    table.lessonKey,
    value,
  );

  _is.ColumnValue<double, double> durationSeconds(double value) =>
      _is.ColumnValue(
        table.durationSeconds,
        value,
      );

  _is.ColumnValue<bool, bool> completed(bool value) => _is.ColumnValue(
    table.completed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PracticeAttemptTable extends _is.Table<int?> {
  PracticeAttemptTable({super.tableRelation})
    : super(tableName: 'practice_attempt') {
    updateTable = PracticeAttemptUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    lessonKey = _is.ColumnEnum(
      'lessonKey',
      this,
      _is.EnumSerialization.byName,
    );
    durationSeconds = _is.ColumnDouble(
      'durationSeconds',
      this,
    );
    completed = _is.ColumnBool(
      'completed',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final PracticeAttemptUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  /// Owner of this row.
  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnEnum<_iqozwg7f.LessonKey> lessonKey;

  late final _is.ColumnDouble durationSeconds;

  late final _is.ColumnBool completed;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: PracticeAttempt.t.authUserId,
      foreignField: _iacs.AuthUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iacs.AuthUserTable(tableRelation: foreignTableRelation),
    );
    return _authUser!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    lessonKey,
    durationSeconds,
    completed,
    createdAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'authUser') {
      return authUser;
    }
    return null;
  }
}

class PracticeAttemptInclude extends _is.IncludeObject {
  PracticeAttemptInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => PracticeAttempt.t;
}

class PracticeAttemptIncludeList extends _is.IncludeList {
  PracticeAttemptIncludeList._({
    _is.WhereExpressionBuilder<PracticeAttemptTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PracticeAttempt.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PracticeAttempt.t;
}

class PracticeAttemptRepository {
  const PracticeAttemptRepository._();

  final attachRow = const PracticeAttemptAttachRowRepository._();

  /// Returns a list of [PracticeAttempt]s matching the given query parameters.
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
  Future<List<PracticeAttempt>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PracticeAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    _is.Transaction? transaction,
    PracticeAttemptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PracticeAttempt>(
      where: where?.call(PracticeAttempt.t),
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PracticeAttempt]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PracticeAttempt.t`.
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
  _ida.Stream<List<PracticeAttempt>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PracticeAttemptTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    PracticeAttemptInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PracticeAttempt>(
      where: where?.call(PracticeAttempt.t),
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PracticeAttempt] matching the given query parameters.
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
  Future<PracticeAttempt?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PracticeAttemptTable>? where,
    int? offset,
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    _is.Transaction? transaction,
    PracticeAttemptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PracticeAttempt>(
      where: where?.call(PracticeAttempt.t),
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PracticeAttempt] by its [id] or null if no such row exists.
  Future<PracticeAttempt?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    PracticeAttemptInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PracticeAttempt>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PracticeAttempt]s in the list and returns the inserted rows.
  ///
  /// The returned [PracticeAttempt]s will have their `id` fields set.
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
  Future<List<PracticeAttempt>> insert(
    _is.DatabaseSession session,
    List<PracticeAttempt> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PracticeAttempt>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PracticeAttempt] and returns the inserted row.
  ///
  /// The returned [PracticeAttempt] will have its `id` field set.
  Future<PracticeAttempt> insertRow(
    _is.DatabaseSession session,
    PracticeAttempt row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PracticeAttempt>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PracticeAttempt]s in the list and returns the resulting rows.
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
  /// The returned [PracticeAttempt]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PracticeAttempt>> upsert(
    _is.DatabaseSession session,
    List<PracticeAttempt> rows, {
    required _is.ColumnSelections<PracticeAttemptTable> conflictColumns,
    _is.ColumnSelections<PracticeAttemptTable>? updateColumns,
    _is.WhereExpressionBuilder<PracticeAttemptTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PracticeAttempt>(
      rows,
      conflictColumns: conflictColumns(PracticeAttempt.t),
      updateColumns: updateColumns?.call(PracticeAttempt.t),
      updateWhere: updateWhere?.call(PracticeAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PracticeAttempt] and returns the resulting row.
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
  /// The returned [PracticeAttempt] will have its `id` field set.
  Future<PracticeAttempt?> upsertRow(
    _is.DatabaseSession session,
    PracticeAttempt row, {
    required _is.ColumnSelections<PracticeAttemptTable> conflictColumns,
    _is.ColumnSelections<PracticeAttemptTable>? updateColumns,
    _is.WhereExpressionBuilder<PracticeAttemptTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PracticeAttempt>(
      row,
      conflictColumns: conflictColumns(PracticeAttempt.t),
      updateColumns: updateColumns?.call(PracticeAttempt.t),
      updateWhere: updateWhere?.call(PracticeAttempt.t),
      transaction: transaction,
    );
  }

  /// Updates all [PracticeAttempt]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PracticeAttempt>> update(
    _is.DatabaseSession session,
    List<PracticeAttempt> rows, {
    _is.ColumnSelections<PracticeAttemptTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PracticeAttempt>(
      rows,
      columns: columns?.call(PracticeAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PracticeAttempt]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PracticeAttempt> updateRow(
    _is.DatabaseSession session,
    PracticeAttempt row, {
    _is.ColumnSelections<PracticeAttemptTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PracticeAttempt>(
      row,
      columns: columns?.call(PracticeAttempt.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PracticeAttempt] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PracticeAttempt?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PracticeAttemptUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PracticeAttempt>(
      id,
      columnValues: columnValues(PracticeAttempt.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PracticeAttempt]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PracticeAttempt>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PracticeAttemptUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PracticeAttemptTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PracticeAttempt>(
      columnValues: columnValues(PracticeAttempt.t.updateTable),
      where: where(PracticeAttempt.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PracticeAttempt]s in the list and returns the deleted rows.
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
  Future<List<PracticeAttempt>> delete(
    _is.DatabaseSession session,
    List<PracticeAttempt> rows, {
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PracticeAttempt>(
      rows,
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PracticeAttempt].
  Future<PracticeAttempt> deleteRow(
    _is.DatabaseSession session,
    PracticeAttempt row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PracticeAttempt>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PracticeAttempt>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PracticeAttemptTable> where,
    _is.OrderByBuilder<PracticeAttemptTable>? orderBy,
    _is.OrderByListBuilder<PracticeAttemptTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PracticeAttempt>(
      where: where(PracticeAttempt.t),
      orderBy: orderBy?.call(PracticeAttempt.t),
      orderByList: orderByList?.call(PracticeAttempt.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PracticeAttemptTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PracticeAttempt>(
      where: where?.call(PracticeAttempt.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PracticeAttempt] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PracticeAttemptTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PracticeAttempt>(
      where: where(PracticeAttempt.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class PracticeAttemptAttachRowRepository {
  const PracticeAttemptAttachRowRepository._();

  /// Creates a relation between the given [PracticeAttempt] and [AuthUser]
  /// by setting the [PracticeAttempt]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    PracticeAttempt practiceAttempt,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (practiceAttempt.id == null) {
      throw ArgumentError.notNull('practiceAttempt.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $practiceAttempt = practiceAttempt.copyWith(authUserId: authUser.id);
    await session.db.updateRow<PracticeAttempt>(
      $practiceAttempt,
      columns: [PracticeAttempt.t.authUserId],
      transaction: transaction,
    );
  }
}
