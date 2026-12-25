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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:voxora_client/src/protocol/protocol.dart' as _iax03a8b;
import '../learn/lesson_key.dart' as _iqozwg7f;

abstract class PracticeAttempt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _iqozwg7f.LessonKey lessonKey,
    required double durationSeconds,
    required bool completed,
    DateTime? createdAt,
  }) = _PracticeAttemptImpl;

  factory PracticeAttempt.fromJson(Map<String, dynamic> jsonSerialization) {
    return PracticeAttempt(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iax03a8b.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      lessonKey: _iqozwg7f.LessonKey.fromJson(
        (jsonSerialization['lessonKey'] as String),
      ),
      durationSeconds: (jsonSerialization['durationSeconds'] as num).toDouble(),
      completed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['completed'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  /// Owner of this row.
  _iacc.AuthUser? authUser;

  _iqozwg7f.LessonKey lessonKey;

  double durationSeconds;

  bool completed;

  DateTime createdAt;

  /// Returns a shallow copy of this [PracticeAttempt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PracticeAttempt copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedPracticeAttempt$authUser(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPracticeAttempt$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedPracticeAttempt$authUser();
}

class _PracticeAttemptImpl extends PracticeAttempt {
  _PracticeAttemptImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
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
  @_isc.useResult
  @override
  PracticeAttempt copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedPracticeAttempt$authUser(),
    _iqozwg7f.LessonKey? lessonKey,
    double? durationSeconds,
    bool? completed,
    DateTime? createdAt,
  }) {
    return PracticeAttempt(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      lessonKey: lessonKey ?? this.lessonKey,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
