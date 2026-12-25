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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:voxora_client/src/protocol/game/game_score.dart' as _imlwps56;
import 'common/voxora_exception.dart' as _ie0mydae;
import 'game/game_mode.dart' as _iq93n39m;
import 'game/game_score.dart' as _irdrhpvw;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'learn/learn_progress.dart' as _i7nhryvy;
import 'learn/lesson_key.dart' as _i6c4ixgd;
import 'learn/practice_attempt.dart' as _isriccps;
import 'studio/brush_type.dart' as _isac0jmk;
import 'studio/studio_preference.dart' as _is1pfa97;
export 'common/voxora_exception.dart';
export 'game/game_mode.dart';
export 'game/game_score.dart';
export 'greetings/greeting.dart';
export 'learn/learn_progress.dart';
export 'learn/lesson_key.dart';
export 'learn/practice_attempt.dart';
export 'studio/brush_type.dart';
export 'studio/studio_preference.dart';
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
          _isc.getType<_ie0mydae.VoxoraException>,
          _isc.getType<_iq93n39m.GameMode>,
          _isc.getType<_irdrhpvw.GameScore>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i7nhryvy.LearnProgress>,
          _isc.getType<_i6c4ixgd.LessonKey>,
          _isc.getType<_isriccps.PracticeAttempt>,
          _isc.getType<_isac0jmk.BrushType>,
          _isc.getType<_is1pfa97.StudioPreference>,
          _isc.getType<_ie0mydae.VoxoraException?>,
          _isc.getType<_iq93n39m.GameMode?>,
          _isc.getType<_irdrhpvw.GameScore?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i7nhryvy.LearnProgress?>,
          _isc.getType<_i6c4ixgd.LessonKey?>,
          _isc.getType<_isriccps.PracticeAttempt?>,
          _isc.getType<_isac0jmk.BrushType?>,
          _isc.getType<_is1pfa97.StudioPreference?>,
          _isc.getType<List<_i6c4ixgd.LessonKey>>,
          _isc.getType<List<_imlwps56.GameScore>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'VoxoraException',
          'GameMode',
          'GameScore',
          'Greeting',
          'LearnProgress',
          'LessonKey',
          'PracticeAttempt',
          'BrushType',
          'StudioPreference',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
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

    if (t == _ie0mydae.VoxoraException) {
      return _ie0mydae.VoxoraException.fromJson(data) as T;
    }
    if (t == _iq93n39m.GameMode) {
      return _iq93n39m.GameMode.fromJson(data) as T;
    }
    if (t == _irdrhpvw.GameScore) {
      return _irdrhpvw.GameScore.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i7nhryvy.LearnProgress) {
      return _i7nhryvy.LearnProgress.fromJson(data) as T;
    }
    if (t == _i6c4ixgd.LessonKey) {
      return _i6c4ixgd.LessonKey.fromJson(data) as T;
    }
    if (t == _isriccps.PracticeAttempt) {
      return _isriccps.PracticeAttempt.fromJson(data) as T;
    }
    if (t == _isac0jmk.BrushType) {
      return _isac0jmk.BrushType.fromJson(data) as T;
    }
    if (t == _is1pfa97.StudioPreference) {
      return _is1pfa97.StudioPreference.fromJson(data) as T;
    }
    if (t == _isc.getType<_ie0mydae.VoxoraException?>()) {
      return (data != null ? _ie0mydae.VoxoraException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq93n39m.GameMode?>()) {
      return (data != null ? _iq93n39m.GameMode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irdrhpvw.GameScore?>()) {
      return (data != null ? _irdrhpvw.GameScore.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7nhryvy.LearnProgress?>()) {
      return (data != null ? _i7nhryvy.LearnProgress.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6c4ixgd.LessonKey?>()) {
      return (data != null ? _i6c4ixgd.LessonKey.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isriccps.PracticeAttempt?>()) {
      return (data != null ? _isriccps.PracticeAttempt.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isac0jmk.BrushType?>()) {
      return (data != null ? _isac0jmk.BrushType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_is1pfa97.StudioPreference?>()) {
      return (data != null ? _is1pfa97.StudioPreference.fromJson(data) : null)
          as T;
    }
    if (t == List<_i6c4ixgd.LessonKey>) {
      return (data as List)
              .map((e) => deserialize<_i6c4ixgd.LessonKey>(e))
              .toList()
          as T;
    }
    if (t == List<_imlwps56.GameScore>) {
      return (data as List)
              .map((e) => deserialize<_imlwps56.GameScore>(e))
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
      _ie0mydae.VoxoraException => 'VoxoraException',
      _iq93n39m.GameMode => 'GameMode',
      _irdrhpvw.GameScore => 'GameScore',
      _izw8z7ou.Greeting => 'Greeting',
      _i7nhryvy.LearnProgress => 'LearnProgress',
      _i6c4ixgd.LessonKey => 'LessonKey',
      _isriccps.PracticeAttempt => 'PracticeAttempt',
      _isac0jmk.BrushType => 'BrushType',
      _is1pfa97.StudioPreference => 'StudioPreference',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('voxora.', '');
    }

    switch (data) {
      case _ie0mydae.VoxoraException():
        return 'VoxoraException';
      case _iq93n39m.GameMode():
        return 'GameMode';
      case _irdrhpvw.GameScore():
        return 'GameScore';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i7nhryvy.LearnProgress():
        return 'LearnProgress';
      case _i6c4ixgd.LessonKey():
        return 'LessonKey';
      case _isriccps.PracticeAttempt():
        return 'PracticeAttempt';
      case _isac0jmk.BrushType():
        return 'BrushType';
      case _is1pfa97.StudioPreference():
        return 'StudioPreference';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'VoxoraException') {
      return deserialize<_ie0mydae.VoxoraException>(data['data']);
    }
    if (dataClassName == 'GameMode') {
      return deserialize<_iq93n39m.GameMode>(data['data']);
    }
    if (dataClassName == 'GameScore') {
      return deserialize<_irdrhpvw.GameScore>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'LearnProgress') {
      return deserialize<_i7nhryvy.LearnProgress>(data['data']);
    }
    if (dataClassName == 'LessonKey') {
      return deserialize<_i6c4ixgd.LessonKey>(data['data']);
    }
    if (dataClassName == 'PracticeAttempt') {
      return deserialize<_isriccps.PracticeAttempt>(data['data']);
    }
    if (dataClassName == 'BrushType') {
      return deserialize<_isac0jmk.BrushType>(data['data']);
    }
    if (dataClassName == 'StudioPreference') {
      return deserialize<_is1pfa97.StudioPreference>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('voxora', this);
    _iacc.Protocol().registerHostProtocol('voxora', this);
  }

  @override
  String getModuleName() => 'voxora';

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
