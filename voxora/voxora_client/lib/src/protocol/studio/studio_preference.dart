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
import '../studio/brush_type.dart' as _itftwu39;

abstract class StudioPreference
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StudioPreference._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.brush,
    required this.colorValue,
    required this.brushSize,
  });

  factory StudioPreference({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _itftwu39.BrushType brush,
    required int colorValue,
    required double brushSize,
  }) = _StudioPreferenceImpl;

  factory StudioPreference.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudioPreference(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iax03a8b.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      brush: _itftwu39.BrushType.fromJson(
        (jsonSerialization['brush'] as String),
      ),
      colorValue: jsonSerialization['colorValue'] as int,
      brushSize: (jsonSerialization['brushSize'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  /// Owner of this row.
  _iacc.AuthUser? authUser;

  _itftwu39.BrushType brush;

  int colorValue;

  double brushSize;

  /// Returns a shallow copy of this [StudioPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StudioPreference copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedStudioPreference$authUser(),
    _itftwu39.BrushType? brush,
    int? colorValue,
    double? brushSize,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudioPreference',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'brush': brush.toJson(),
      'colorValue': colorValue,
      'brushSize': brushSize,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudioPreference',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'brush': brush.toJson(),
      'colorValue': colorValue,
      'brushSize': brushSize,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStudioPreference$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedStudioPreference$authUser();
}

class _StudioPreferenceImpl extends StudioPreference {
  _StudioPreferenceImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required _itftwu39.BrushType brush,
    required int colorValue,
    required double brushSize,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         brush: brush,
         colorValue: colorValue,
         brushSize: brushSize,
       );

  /// Returns a shallow copy of this [StudioPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StudioPreference copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedStudioPreference$authUser(),
    _itftwu39.BrushType? brush,
    int? colorValue,
    double? brushSize,
  }) {
    return StudioPreference(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      brush: brush ?? this.brush,
      colorValue: colorValue ?? this.colorValue,
      brushSize: brushSize ?? this.brushSize,
    );
  }
}
