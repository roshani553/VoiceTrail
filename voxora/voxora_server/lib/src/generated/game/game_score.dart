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
import '../game/game_mode.dart' as _in8sp60c;

abstract class GameScore
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GameScore._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.mode,
    required this.score,
    required this.playedSeconds,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory GameScore({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _in8sp60c.GameMode mode,
    required double score,
    required double playedSeconds,
    DateTime? createdAt,
  }) = _GameScoreImpl;

  factory GameScore.fromJson(Map<String, dynamic> jsonSerialization) {
    return GameScore(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _itgba66e.Protocol().deserialize<_iacs.AuthUser>(
              jsonSerialization['authUser'],
            ),
      mode: _in8sp60c.GameMode.fromJson((jsonSerialization['mode'] as String)),
      score: (jsonSerialization['score'] as num).toDouble(),
      playedSeconds: (jsonSerialization['playedSeconds'] as num).toDouble(),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = GameScoreTable();

  static const db = GameScoreRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  /// Owner of this row.
  _iacs.AuthUser? authUser;

  _in8sp60c.GameMode mode;

  double score;

  double playedSeconds;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GameScore]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GameScore copyWith({
    int? id,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedGameScore$authUser(),
    _in8sp60c.GameMode? mode,
    double? score,
    double? playedSeconds,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GameScore',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'mode': mode.toJson(),
      'score': score,
      'playedSeconds': playedSeconds,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GameScore',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'mode': mode.toJson(),
      'score': score,
      'playedSeconds': playedSeconds,
      'createdAt': createdAt.toJson(),
    };
  }

  static GameScoreInclude include({_iacs.AuthUserInclude? authUser}) {
    return GameScoreInclude._(authUser: authUser);
  }

  static GameScoreIncludeList includeList({
    _is.WhereExpressionBuilder<GameScoreTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    GameScoreInclude? include,
  }) {
    return GameScoreIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedGameScore$authUser extends _is.UndefinedSentinel
    implements _iacs.AuthUser {
  const _UndefinedGameScore$authUser();
}

class _GameScoreImpl extends GameScore {
  _GameScoreImpl({
    int? id,
    required _is.UuidValue authUserId,
    _iacs.AuthUser? authUser,
    required _in8sp60c.GameMode mode,
    required double score,
    required double playedSeconds,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         mode: mode,
         score: score,
         playedSeconds: playedSeconds,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GameScore]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GameScore copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    _iacs.AuthUser? authUser = const _UndefinedGameScore$authUser(),
    _in8sp60c.GameMode? mode,
    double? score,
    double? playedSeconds,
    DateTime? createdAt,
  }) {
    return GameScore(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _is.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      mode: mode ?? this.mode,
      score: score ?? this.score,
      playedSeconds: playedSeconds ?? this.playedSeconds,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GameScoreUpdateTable extends _is.UpdateTable<GameScoreTable> {
  GameScoreUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<_in8sp60c.GameMode, _in8sp60c.GameMode> mode(
    _in8sp60c.GameMode value,
  ) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<double, double> score(double value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<double, double> playedSeconds(double value) =>
      _is.ColumnValue(
        table.playedSeconds,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GameScoreTable extends _is.Table<int?> {
  GameScoreTable({super.tableRelation}) : super(tableName: 'game_score') {
    updateTable = GameScoreUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    mode = _is.ColumnEnum(
      'mode',
      this,
      _is.EnumSerialization.byName,
    );
    score = _is.ColumnDouble(
      'score',
      this,
    );
    playedSeconds = _is.ColumnDouble(
      'playedSeconds',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final GameScoreUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  /// Owner of this row.
  _iacs.AuthUserTable? _authUser;

  late final _is.ColumnEnum<_in8sp60c.GameMode> mode;

  late final _is.ColumnDouble score;

  late final _is.ColumnDouble playedSeconds;

  late final _is.ColumnDateTime createdAt;

  _iacs.AuthUserTable get authUser {
    if (_authUser != null) return _authUser!;
    _authUser = _is.createRelationTable(
      relationFieldName: 'authUser',
      field: GameScore.t.authUserId,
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
    mode,
    score,
    playedSeconds,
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

class GameScoreInclude extends _is.IncludeObject {
  GameScoreInclude._({_iacs.AuthUserInclude? authUser}) {
    _authUser = authUser;
  }

  _iacs.AuthUserInclude? _authUser;

  @override
  Map<String, _is.Include?> get includes => {'authUser': _authUser};

  @override
  _is.Table<int?> get table => GameScore.t;
}

class GameScoreIncludeList extends _is.IncludeList {
  GameScoreIncludeList._({
    _is.WhereExpressionBuilder<GameScoreTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GameScore.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GameScore.t;
}

class GameScoreRepository {
  const GameScoreRepository._();

  final attachRow = const GameScoreAttachRowRepository._();

  /// Returns a list of [GameScore]s matching the given query parameters.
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
  Future<List<GameScore>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameScoreTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    _is.Transaction? transaction,
    GameScoreInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GameScore>(
      where: where?.call(GameScore.t),
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GameScore]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GameScore.t`.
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
  _ida.Stream<List<GameScore>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameScoreTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    GameScoreInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GameScore>(
      where: where?.call(GameScore.t),
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GameScore] matching the given query parameters.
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
  Future<GameScore?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameScoreTable>? where,
    int? offset,
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    _is.Transaction? transaction,
    GameScoreInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GameScore>(
      where: where?.call(GameScore.t),
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GameScore] by its [id] or null if no such row exists.
  Future<GameScore?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    GameScoreInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GameScore>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GameScore]s in the list and returns the inserted rows.
  ///
  /// The returned [GameScore]s will have their `id` fields set.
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
  Future<List<GameScore>> insert(
    _is.DatabaseSession session,
    List<GameScore> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GameScore>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GameScore] and returns the inserted row.
  ///
  /// The returned [GameScore] will have its `id` field set.
  Future<GameScore> insertRow(
    _is.DatabaseSession session,
    GameScore row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GameScore>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GameScore]s in the list and returns the resulting rows.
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
  /// The returned [GameScore]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameScore>> upsert(
    _is.DatabaseSession session,
    List<GameScore> rows, {
    required _is.ColumnSelections<GameScoreTable> conflictColumns,
    _is.ColumnSelections<GameScoreTable>? updateColumns,
    _is.WhereExpressionBuilder<GameScoreTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GameScore>(
      rows,
      conflictColumns: conflictColumns(GameScore.t),
      updateColumns: updateColumns?.call(GameScore.t),
      updateWhere: updateWhere?.call(GameScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GameScore] and returns the resulting row.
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
  /// The returned [GameScore] will have its `id` field set.
  Future<GameScore?> upsertRow(
    _is.DatabaseSession session,
    GameScore row, {
    required _is.ColumnSelections<GameScoreTable> conflictColumns,
    _is.ColumnSelections<GameScoreTable>? updateColumns,
    _is.WhereExpressionBuilder<GameScoreTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GameScore>(
      row,
      conflictColumns: conflictColumns(GameScore.t),
      updateColumns: updateColumns?.call(GameScore.t),
      updateWhere: updateWhere?.call(GameScore.t),
      transaction: transaction,
    );
  }

  /// Updates all [GameScore]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameScore>> update(
    _is.DatabaseSession session,
    List<GameScore> rows, {
    _is.ColumnSelections<GameScoreTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GameScore>(
      rows,
      columns: columns?.call(GameScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GameScore]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GameScore> updateRow(
    _is.DatabaseSession session,
    GameScore row, {
    _is.ColumnSelections<GameScoreTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GameScore>(
      row,
      columns: columns?.call(GameScore.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GameScore] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GameScore?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GameScoreUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GameScore>(
      id,
      columnValues: columnValues(GameScore.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GameScore]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameScore>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GameScoreUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GameScoreTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GameScore>(
      columnValues: columnValues(GameScore.t.updateTable),
      where: where(GameScore.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GameScore]s in the list and returns the deleted rows.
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
  Future<List<GameScore>> delete(
    _is.DatabaseSession session,
    List<GameScore> rows, {
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GameScore>(
      rows,
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GameScore].
  Future<GameScore> deleteRow(
    _is.DatabaseSession session,
    GameScore row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GameScore>(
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
  Future<List<GameScore>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GameScoreTable> where,
    _is.OrderByBuilder<GameScoreTable>? orderBy,
    _is.OrderByListBuilder<GameScoreTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GameScore>(
      where: where(GameScore.t),
      orderBy: orderBy?.call(GameScore.t),
      orderByList: orderByList?.call(GameScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameScoreTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GameScore>(
      where: where?.call(GameScore.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GameScore] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GameScoreTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GameScore>(
      where: where(GameScore.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class GameScoreAttachRowRepository {
  const GameScoreAttachRowRepository._();

  /// Creates a relation between the given [GameScore] and [AuthUser]
  /// by setting the [GameScore]'s foreign key `authUserId` to refer to the [AuthUser].
  Future<void> authUser(
    _is.DatabaseSession session,
    GameScore gameScore,
    _iacs.AuthUser authUser, {
    _is.Transaction? transaction,
  }) async {
    if (gameScore.id == null) {
      throw ArgumentError.notNull('gameScore.id');
    }
    if (authUser.id == null) {
      throw ArgumentError.notNull('authUser.id');
    }

    var $gameScore = gameScore.copyWith(authUserId: authUser.id);
    await session.db.updateRow<GameScore>(
      $gameScore,
      columns: [GameScore.t.authUserId],
      transaction: transaction,
    );
  }
}
