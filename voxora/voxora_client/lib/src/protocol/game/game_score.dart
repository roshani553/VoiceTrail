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
import '../game/game_mode.dart' as _in8sp60c;

abstract class GameScore
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _in8sp60c.GameMode mode,
    required double score,
    required double playedSeconds,
    DateTime? createdAt,
  }) = _GameScoreImpl;

  factory GameScore.fromJson(Map<String, dynamic> jsonSerialization) {
    return GameScore(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iax03a8b.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      mode: _in8sp60c.GameMode.fromJson((jsonSerialization['mode'] as String)),
      score: (jsonSerialization['score'] as num).toDouble(),
      playedSeconds: (jsonSerialization['playedSeconds'] as num).toDouble(),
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

  _in8sp60c.GameMode mode;

  double score;

  double playedSeconds;

  DateTime createdAt;

  /// Returns a shallow copy of this [GameScore]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GameScore copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedGameScore$authUser(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedGameScore$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedGameScore$authUser();
}

class _GameScoreImpl extends GameScore {
  _GameScoreImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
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
  @_isc.useResult
  @override
  GameScore copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedGameScore$authUser(),
    _in8sp60c.GameMode? mode,
    double? score,
    double? playedSeconds,
    DateTime? createdAt,
  }) {
    return GameScore(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      mode: mode ?? this.mode,
      score: score ?? this.score,
      playedSeconds: playedSeconds ?? this.playedSeconds,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
